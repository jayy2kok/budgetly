package com.budgetly.api.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import java.util.Date;
import javax.crypto.SecretKey;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/** Issues and validates the HMAC-signed JWTs used for API access and refresh tokens. */
@Slf4j
@Component
public class JwtTokenProvider {

  private final SecretKey key;
  private final long expirationMs;
  private final long refreshExpirationMs;

  /** Creates the provider, deriving the signing key from the configured secret. */
  public JwtTokenProvider(
      @Value("${jwt.secret}") String secret,
      @Value("${jwt.expiration}") long expirationMs,
      @Value("${jwt.refresh-expiration}") long refreshExpirationMs) {
    // If the secret is not Base64-encoded, hash it to 256 bits
    byte[] keyBytes;
    try {
      keyBytes = Decoders.BASE64.decode(secret);
    } catch (Exception e) {
      keyBytes = secret.getBytes();
    }
    this.key = Keys.hmacShaKeyFor(keyBytes);
    this.expirationMs = expirationMs;
    this.refreshExpirationMs = refreshExpirationMs;
  }

  /** Issues a short-lived access token for the user. */
  public String generateAccessToken(String userId) {
    return buildToken(userId, expirationMs, "access");
  }

  /** Issues a long-lived refresh token for the user. */
  public String generateRefreshToken(String userId) {
    return buildToken(userId, refreshExpirationMs, "refresh");
  }

  private String buildToken(String userId, long expiryMs, String tokenType) {
    Date now = new Date();
    Date expiry = new Date(now.getTime() + expiryMs);
    return Jwts.builder()
        .subject(userId)
        .claim("type", tokenType)
        .issuedAt(now)
        .expiration(expiry)
        .signWith(key)
        .compact();
  }

  /** Returns the user id stored as the token subject. */
  public String getUserIdFromToken(String token) {
    return parseClaims(token).getSubject();
  }

  /** Whether the token is well-formed and correctly signed. */
  public boolean validateToken(String token) {
    try {
      parseClaims(token);
      return true;
    } catch (JwtException | IllegalArgumentException e) {
      log.warn("Invalid JWT token: {}", e.getMessage());
      return false;
    }
  }

  public long getExpirationMs() {
    return expirationMs;
  }

  private Claims parseClaims(String token) {
    return Jwts.parser().verifyWith(key).build().parseSignedClaims(token).getPayload();
  }
}
