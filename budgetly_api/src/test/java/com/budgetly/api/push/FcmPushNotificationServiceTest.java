package com.budgetly.api.push;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import java.io.IOException;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.net.InetSocketAddress;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.PublicKey;
import java.security.Signature;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * Contract tests for {@link FcmPushNotificationService}, driving it through the real JDK HTTP
 * client against a local {@code com.sun.net.httpserver.HttpServer} that doubles as both the Google
 * OAuth2 token endpoint and the FCM HTTP v1 endpoint.
 *
 * <p>No Mockito: the service talks to a throwaway RSA-2048 service account, so the signed JWT
 * assertion, the token exchange, the access-token cache and the exact message payload are all
 * verified on the wire. This mirrors the no-Mockito E2E convention in {@link
 * com.budgetly.api.e2e.BaseE2ETest} that avoids Byte Buddy friction on Java 25.
 */
class FcmPushNotificationServiceTest {

  private static final String JWT_BEARER_GRANT = "urn:ietf:params:oauth:grant-type:jwt-bearer";
  private static final String FCM_SCOPE = "https://www.googleapis.com/auth/firebase.messaging";
  private static final String PROJECT_ID = "test-project";
  private static final String CLIENT_EMAIL = "fcm@test-project.iam.gserviceaccount.com";
  private static final String ACCESS_TOKEN = "test-access-token";
  private static final String BEARER = "Bearer " + ACCESS_TOKEN;

  @TempDir Path tempDir;

  private HttpServer server;
  private ObjectMapper objectMapper;
  private String baseUrl;
  private String tokenUri;
  private PublicKey publicKey;
  private final List<CapturedRequest> captured = new CopyOnWriteArrayList<>();
  private final List<Throwable> handlerFailures = new CopyOnWriteArrayList<>();
  private final AtomicInteger tokenRequests = new AtomicInteger();
  private final ConcurrentLinkedQueue<Integer> tokenStatuses = new ConcurrentLinkedQueue<>();
  private final ConcurrentLinkedQueue<Integer> fcmStatuses = new ConcurrentLinkedQueue<>();

  @BeforeEach
  void startFakeGoogleEndpoints() throws Exception {
    objectMapper = new ObjectMapper();
    server = HttpServer.create(new InetSocketAddress(0), 0);
    baseUrl = "http://127.0.0.1:" + server.getAddress().getPort();
    tokenUri = baseUrl + "/oauth2/token";
    server.createContext("/", this::handleFakeGoogle);
    server.start();

    KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
    generator.initialize(2048);
    KeyPair keyPair = generator.generateKeyPair();
    publicKey = keyPair.getPublic();
    writeServiceAccount(keyPair);
  }

  @AfterEach
  void stopFakeGoogleEndpoints() throws Exception {
    if (server != null) {
      server.stop(0);
    }
    if (!handlerFailures.isEmpty()) {
      Throwable failure = handlerFailures.getFirst();
      throw new AssertionError("fake Google/FCM endpoint assertion failed", failure);
    }
  }

  @Test
  void send_mintsJwtExchangesTokenAndPostsV1Payload_forEachMessage() throws Exception {
    FcmPushNotificationService service = newService(PROJECT_ID, serviceAccountPath());

    PushMessage first =
        new PushMessage(
            "token-1111", "New expense in Sharma Family", "Asha added 100 INR at Cafe",
            Map.of("type", "EXPENSE", "transactionId", "tx-1"));
    PushMessage second =
        new PushMessage(
            "token-2222", "New expense in Sharma Family", "Asha added 250 INR at BigBazaar",
            Map.of("type", "EXPENSE", "transactionId", "tx-2"));

    service.send(List.of(first, second));

    assertEquals(1, tokenRequests.get(), "the access token must be minted once and cached");
    List<CapturedRequest> sends = requestsToFcm();
    assertEquals(2, sends.size());
    assertFcmRequest(sends.get(0), first);
    assertFcmRequest(sends.get(1), second);
  }

  @Test
  void send_fcmRejectsOneToken_logsAndKeepsSendingToTheNext() throws Exception {
    FcmPushNotificationService service = newService(PROJECT_ID, serviceAccountPath());
    fcmStatuses.add(400);

    service.send(
        List.of(
            new PushMessage("unregistered-token", "Title", "Body", Map.of()),
            new PushMessage("active-token", "Title", "Body", Map.of())));

    List<CapturedRequest> sends = requestsToFcm();
    assertEquals(2, sends.size(), "one rejected token must not abort the remaining fan-out");
    assertEquals("unregistered-token", tokenOf(sends.get(0)));
    assertEquals("active-token", tokenOf(sends.get(1)));
  }

  @Test
  void send_missingProjectId_skipsSendingWithoutThrowing() throws Exception {
    FcmPushNotificationService service = newService(null, serviceAccountPath());

    assertDoesNotThrow(() -> sendSample(service));
    assertTrue(captured.isEmpty(), "no HTTP traffic expected when the project id is missing");
  }

  @Test
  void send_blankProjectId_skipsSendingWithoutThrowing() throws Exception {
    FcmPushNotificationService service = newService("   ", serviceAccountPath());

    assertDoesNotThrow(() -> sendSample(service));
    assertTrue(captured.isEmpty(), "no HTTP traffic expected when the project id is blank");
  }

  @Test
  void send_missingServiceAccountFile_skipsSendingWithoutThrowing() throws Exception {
    FcmPushNotificationService service =
        newService(PROJECT_ID, tempDir.resolve("no-such-service-account.json").toString());

    assertDoesNotThrow(() -> sendSample(service));
    assertTrue(captured.isEmpty(), "no HTTP traffic expected when the key file is missing");
  }

  @Test
  void send_blankServiceAccountFile_skipsSendingWithoutThrowing() throws Exception {
    FcmPushNotificationService service = newService(PROJECT_ID, "");

    assertDoesNotThrow(() -> sendSample(service));
    assertTrue(captured.isEmpty(), "no HTTP traffic expected when the key file path is blank");
  }

  @Test
  void send_oauthTokenExchangeFails_skipsSendingWithoutThrowing() throws Exception {
    FcmPushNotificationService service = newService(PROJECT_ID, serviceAccountPath());
    tokenStatuses.add(500);

    assertDoesNotThrow(() -> sendSample(service));

    assertEquals(1, tokenRequests.get(), "the token exchange must be attempted");
    assertTrue(
        requestsToFcm().isEmpty(), "no FCM call expected when the OAuth token exchange fails");
  }

  @Test
  void send_malformedPrivateKey_skipsSendingWithoutThrowing() throws Exception {
    String path = writeMalformedServiceAccount();
    FcmPushNotificationService service = newService(PROJECT_ID, path);

    assertDoesNotThrow(() -> sendSample(service));
    assertTrue(captured.isEmpty(), "no HTTP traffic expected when the private key is malformed");
  }

  private String writeMalformedServiceAccount() throws IOException {
    Path path = tempDir.resolve("malformed-service-account.json");
    Map<String, String> account =
        Map.of(
            "type", "service_account",
            "project_id", PROJECT_ID,
            "client_email", CLIENT_EMAIL,
            "token_uri", tokenUri,
            "private_key", "not-a-pem-encoded-key");
    Files.writeString(
        path, objectMapper.writeValueAsString(account), StandardCharsets.UTF_8);
    return path.toString();
  }

  private FcmPushNotificationService newService(String projectId, String serviceAccountFile)
      throws Exception {
    FcmPushNotificationService service = new FcmPushNotificationService(objectMapper);
    setField(service, "projectId", projectId);
    setField(service, "serviceAccountFile", serviceAccountFile);
    setField(service, "baseUrl", baseUrl);
    service.loadCredentials();
    return service;
  }

  private static void setField(Object target, String name, Object value) throws Exception {
    Field field = FcmPushNotificationService.class.getDeclaredField(name);
    field.setAccessible(true);
    field.set(target, value);
  }

  private String serviceAccountPath() {
    return tempDir.resolve("service-account.json").toString();
  }

  private void writeServiceAccount(KeyPair keyPair) throws IOException {
    String privateKey =
        "-----BEGIN PRIVATE KEY-----\n"
            + Base64.getEncoder().encodeToString(keyPair.getPrivate().getEncoded())
            + "\n-----END PRIVATE KEY-----\n";
    Map<String, String> account =
        Map.of(
            "type", "service_account",
            "project_id", PROJECT_ID,
            "client_email", CLIENT_EMAIL,
            "token_uri", tokenUri,
            "private_key", privateKey);
    Files.writeString(
        Path.of(serviceAccountPath()),
        objectMapper.writeValueAsString(account),
        StandardCharsets.UTF_8);
  }

  private List<CapturedRequest> requestsToFcm() {
    return captured.stream()
        .filter(capturedRequest -> capturedRequest.path().startsWith("/v1/projects/"))
        .toList();
  }

  private void assertFcmRequest(CapturedRequest request, PushMessage message) throws Exception {
    assertEquals("POST", request.method());
    assertEquals("/v1/projects/" + PROJECT_ID + "/messages:send", request.path());
    assertEquals(BEARER, request.authorization());
    JsonNode payload = objectMapper.readTree(request.body());
    JsonNode sentMessage = payload.path("message");
    assertEquals(message.token(), sentMessage.path("token").asText());
    assertEquals(
        message.title(), sentMessage.path("notification").path("title").asText());
    assertEquals(message.body(), sentMessage.path("notification").path("body").asText());
    for (Map.Entry<String, String> entry : message.data().entrySet()) {
      assertEquals(entry.getValue(), sentMessage.path("data").path(entry.getKey()).asText());
    }
    assertEquals("high", sentMessage.path("android").path("priority").asText());
  }

  private String tokenOf(CapturedRequest request) throws Exception {
    return objectMapper.readTree(request.body()).path("message").path("token").asText();
  }

  private static void sendSample(FcmPushNotificationService service) {
    service.send(List.of(new PushMessage("token", "Title", "Body", Map.of())));
  }

  private void handleFakeGoogle(HttpExchange exchange) {
    try {
      handleRequest(exchange);
    } catch (Throwable failure) {
      handlerFailures.add(failure);
      try {
        exchange.sendResponseHeaders(500, -1);
      } catch (IOException ignored) {
        // connection was already closed; the recorded failure is what matters
      } finally {
        exchange.close();
      }
    }
  }

  private void handleRequest(HttpExchange exchange) throws Exception {
    String path = exchange.getRequestURI().getPath();
    String body = new String(exchange.getRequestBody().readAllBytes(), StandardCharsets.UTF_8);
    captured.add(
        new CapturedRequest(
            exchange.getRequestMethod(), path,
            exchange.getRequestHeaders().getFirst("Authorization"), body));
    if (path.startsWith("/oauth2/token")) {
      tokenRequests.incrementAndGet();
      verifyJwtAssertion(asFormParams(body));
      Integer status = tokenStatuses.poll();
      if (status == null || isSuccess(status)) {
        respond(
            exchange, 200, "{\"access_token\":\"" + ACCESS_TOKEN + "\",\"expires_in\":3600}");
      } else {
        respond(exchange, status, "{\"error\":\"invalid_grant\"}");
      }
    } else if (path.startsWith("/v1/projects/")) {
      Integer status = fcmStatuses.poll();
      if (status == null || isSuccess(status)) {
        respond(exchange, 200, "{\"name\":\"projects/" + PROJECT_ID + "/messages/fake\"}");
      } else {
        respond(exchange, status, "{\"error\":{\"code\":" + status + ",\"message\":\"boom\"}}");
      }
    } else {
      respond(exchange, 404, "{}");
    }
  }

  private void verifyJwtAssertion(Map<String, String> formParams) throws Exception {
    assertEquals(JWT_BEARER_GRANT, formParams.get("grant_type"));
    String[] parts = formParams.get("assertion").split("\\.");
    assertEquals(3, parts.length);
    JsonNode header = objectMapper.readTree(decodeUrlSegment(parts[0]));
    JsonNode claims = objectMapper.readTree(decodeUrlSegment(parts[1]));
    assertEquals("RS256", header.path("alg").asText());
    assertEquals("JWT", header.path("typ").asText());
    assertEquals(CLIENT_EMAIL, claims.path("iss").asText());
    assertEquals(FCM_SCOPE, claims.path("scope").asText());
    assertEquals(tokenUri, claims.path("aud").asText());
    assertEquals(3600, claims.path("exp").asLong() - claims.path("iat").asLong());
    assertTrue(
        isRsaSignatureValid(parts), "JWT assertion must be signed with the service-account key");
  }

  private boolean isRsaSignatureValid(String[] parts) throws Exception {
    String unsigned = parts[0] + "." + parts[1];
    Signature signature = Signature.getInstance("SHA256withRSA");
    signature.initVerify(publicKey);
    signature.update(unsigned.getBytes(StandardCharsets.US_ASCII));
    return signature.verify(Base64.getUrlDecoder().decode(parts[2]));
  }

  private static byte[] decodeUrlSegment(String segment) {
    return Base64.getUrlDecoder().decode(segment);
  }

  private static Map<String, String> asFormParams(String body) {
    Map<String, String> params = new HashMap<>();
    for (String pair : body.split("&")) {
      int separator = pair.indexOf('=');
      if (separator >= 0) {
        params.put(
            URLDecoder.decode(pair.substring(0, separator), StandardCharsets.UTF_8),
            URLDecoder.decode(pair.substring(separator + 1), StandardCharsets.UTF_8));
      }
    }
    return params;
  }

  private static boolean isSuccess(int status) {
    return status >= 200 && status < 300;
  }

  private static void respond(HttpExchange exchange, int status, String body) throws IOException {
    byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
    exchange.getResponseHeaders().set("Content-Type", "application/json");
    exchange.sendResponseHeaders(status, bytes.length);
    try (OutputStream output = exchange.getResponseBody()) {
      output.write(bytes);
    }
  }

  /** One HTTP request captured by the fake Google/FCM server. */
  private record CapturedRequest(String method, String path, String authorization, String body) {}
}