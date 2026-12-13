---
title: FCM push tests run the real service on a wire against a JDK HttpServer with reflection-injected config
author: Jayy2kok
date: 2026-12-13
branch: jayy2kok/backend-fcm
id: l-9c6f6d36
scope: repo
status: active
src: agent
touches:
  - ".github/copilot-instructions.md"
  - budgetly_api/src/test/java/com/budgetly/api/push/FcmPushNotificationServiceTest.java
  - budgetly_api/src/main/java/com/budgetly/api/push/FcmPushNotificationService.java
---

## Decided
FcmPushNotificationService has no setters and no Spring test fixture, so its contract is verified in a plain JUnit 5 test (no Mockito, matching the BaseE2ETest no-Mockito convention for Java 25). One com.sun.net.httpserver.HttpServer on an ephemeral loopback port doubles as BOTH the OAuth2 token endpoint and the FCM HTTP v1 endpoint: the service's private @Value fields base-url (prefix of /v1/projects/{projectId}/messages:send) and the OAuth token_uri that is read from the service-account JSON can both point at the same local origin, so a single path-switching handler serves the whole exchange. The still-null private @Value fields (projectId, serviceAccountFile, baseUrl) are injected with java.lang.reflect.Field.setAccessible(true). A generated RSA-2048 KeyPairGenerator keypair fills the private_key in the throwaway service-account JSON and the public half verifies the RS256 JWT signature, so the assertion is checked on the wire. Skip paths (empty project id, missing service-account file) are asserted by expecting zero captured HTTP requests, no exception.

## Tried and ruled out
- Mockito mocking the service or HttpClient: rejected; it would not have exercised the JWT/token-exchange/payload code and fights the no-Mockito Java 25 convention.
- A full Spring context or Spring ReflectionTestUtils to set the fields: unnecessary; the class needs only three string fields set before the package-private loadCredentials() runs, which a same-package test can call directly.

## Watch out
- The HttpServer handler thread swallows assertion failures as an unhandled 500 that the service quietly logs: record Throwable into a thread-safe list and rethrow one in @AfterEach, or the root cause vanishes and the test fails on a misleading empty-capture assertion.
- Handler must branch on the request path (/oauth2/token vs /v1/projects/...); both endpoints share one origin.
- FcmPushNotificationService uses the JDK HttpClient with no Google auth stack, so a plain JDK HttpServer is a faithful double rather than a leaky mock.

In the code:
- budgetly_api/src/test/java/com/budgetly/api/push/FcmPushNotificationServiceTest.java
- budgetly_api/src/main/java/com/budgetly/api/push/FcmPushNotificationService.java
- grant type: grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer; scope=https://www.googleapis.com/auth/firebase.messaging
- Run: JAVA_HOME="C:/Program Files/Java/jdk-25" ./mvnw clean compile checkstyle:check test
