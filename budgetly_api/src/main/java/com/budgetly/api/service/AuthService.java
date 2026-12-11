package com.budgetly.api.service;

import com.budgetly.api.document.UserDocument;
import com.budgetly.api.exception.AuthNotConfiguredException;
import com.budgetly.api.exception.ResourceNotFoundException;
import com.budgetly.api.generated.model.AuthResponse;
import com.budgetly.api.generated.model.GoogleSignInRequest;
import com.budgetly.api.generated.model.RefreshTokenRequest;
import com.budgetly.api.generated.model.User;
import com.budgetly.api.repository.UserRepository;
import com.budgetly.api.security.GoogleAuthConfigValidator;
import com.budgetly.api.security.GoogleTokenVerifier;
import com.budgetly.api.security.JwtTokenProvider;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import java.net.URI;
import java.time.ZoneOffset;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * Handles user authentication: verifying Google ID tokens, issuing JWT access/refresh token pairs,
 * and resolving the authenticated user.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthService {

  private final GoogleTokenVerifier googleTokenVerifier;
  private final GoogleAuthConfigValidator googleAuthConfigValidator;
  private final JwtTokenProvider jwtTokenProvider;
  private final UserRepository userRepository;

  /**
   * Verifies a Google ID token and signs the user in, creating the user record on first sign-in and
   * refreshing the stored profile on subsequent ones. Returns a fresh access/refresh token pair.
   */
  public AuthResponse googleSignIn(GoogleSignInRequest request) {
    // Surface a misconfigured server (missing/placeholder GOOGLE_CLIENT_ID) as 503
    // instead of letting every attempt degrade into an opaque 400 "invalid token".
    if (!googleAuthConfigValidator.isConfigured()) {
      throw new AuthNotConfiguredException(
          "Google sign-in is not configured on this server; set GOOGLE_CLIENT_ID to a real web"
              + " client ID.");
    }

    GoogleIdToken.Payload payload = googleTokenVerifier.verify(request.getIdToken());
    if (payload == null) {
      throw new IllegalArgumentException("Invalid Google ID token");
    }

    String googleId = payload.getSubject();
    String email = payload.getEmail();
    String displayName = (String) payload.get("name");
    String avatarUrl = (String) payload.get("picture");

    // Find or create user
    UserDocument user =
        userRepository
            .findByGoogleId(googleId)
            .orElseGet(() -> {
              UserDocument newUser =
                  UserDocument.builder()
                      .googleId(googleId)
                      .email(email)
                      .displayName(displayName != null ? displayName : email)
                      .avatarUrl(avatarUrl)
                      .build();
              return userRepository.save(newUser);
            });

    // Update profile info
    boolean dirty = false;
    if (displayName != null && !displayName.equals(user.getDisplayName())) {
      user.setDisplayName(displayName);
      dirty = true;
    }
    if (avatarUrl != null && !avatarUrl.equals(user.getAvatarUrl())) {
      user.setAvatarUrl(avatarUrl);
      dirty = true;
    }
    if (dirty) {
      userRepository.save(user);
    }

    String accessToken = jwtTokenProvider.generateAccessToken(user.getId());
    String refreshToken = jwtTokenProvider.generateRefreshToken(user.getId());

    AuthResponse response = new AuthResponse();
    response.setAccessToken(accessToken);
    response.setRefreshToken(refreshToken);
    response.setExpiresIn((int) (jwtTokenProvider.getExpirationMs() / 1000));
    response.setUser(toUserDto(user));
    return response;
  }

  /**
   * Exchanges a valid refresh token for a new access/refresh token pair, re-issuing both so refresh
   * tokens rotate on every use.
   */
  public AuthResponse refreshToken(RefreshTokenRequest request) {
    String refreshToken = request.getRefreshToken();
    if (!jwtTokenProvider.validateToken(refreshToken)) {
      throw new IllegalArgumentException("Invalid or expired refresh token");
    }
    String userId = jwtTokenProvider.getUserIdFromToken(refreshToken);
    UserDocument user =
        userRepository
            .findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User", userId));

    String newAccessToken = jwtTokenProvider.generateAccessToken(userId);
    String newRefreshToken = jwtTokenProvider.generateRefreshToken(userId);

    AuthResponse response = new AuthResponse();
    response.setAccessToken(newAccessToken);
    response.setRefreshToken(newRefreshToken);
    response.setExpiresIn((int) (jwtTokenProvider.getExpirationMs() / 1000));
    response.setUser(toUserDto(user));
    return response;
  }

  /** Loads the authenticated user's profile DTO. */
  public User getCurrentUser(String userId) {
    UserDocument user =
        userRepository
            .findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User", userId));
    return toUserDto(user);
  }

  /** Maps a user document to the API {@link User} DTO shared by auth and member endpoints. */
  public static User toUserDto(UserDocument doc) {
    User dto = new User();
    dto.setId(doc.getId());
    dto.setGoogleId(doc.getGoogleId());
    dto.setDisplayName(doc.getDisplayName());
    dto.setEmail(doc.getEmail());
    // avatarUrl may be URI or String depending on generated model
    if (doc.getAvatarUrl() != null) {
      try {
        dto.setAvatarUrl(URI.create(doc.getAvatarUrl()));
      } catch (Exception e) {
        // If generated model has String type, this won't compile — handled at generate time
        log.debug("avatarUrl not set as URI: {}", e.getMessage());
      }
    }
    if (doc.getCreatedAt() != null) {
      dto.setCreatedAt(doc.getCreatedAt().atOffset(ZoneOffset.UTC));
    }
    return dto;
  }

  /** Loads the user's raw document or throws a 404 when the id is unknown. */
  public UserDocument getUserDocument(String userId) {
    return userRepository
        .findById(userId)
        .orElseThrow(() -> new ResourceNotFoundException("User", userId));
  }
}
