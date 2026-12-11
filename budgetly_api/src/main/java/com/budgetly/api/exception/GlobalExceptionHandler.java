package com.budgetly.api.exception;

import jakarta.servlet.http.HttpServletRequest;
import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.Map;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

/** Maps domain and framework exceptions to JSON error responses with a consistent body shape. */
@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

  /** Maps a missing resource to HTTP 404. */
  @ExceptionHandler(ResourceNotFoundException.class)
  public ResponseEntity<Map<String, Object>> handleNotFound(
      ResourceNotFoundException ex, HttpServletRequest request) {
    return buildError(HttpStatus.NOT_FOUND, ex.getMessage(), request.getRequestURI());
  }

  /** Maps an authorization failure to HTTP 403. */
  @ExceptionHandler(ForbiddenException.class)
  public ResponseEntity<Map<String, Object>> handleForbidden(
      ForbiddenException ex, HttpServletRequest request) {
    return buildError(HttpStatus.FORBIDDEN, ex.getMessage(), request.getRequestURI());
  }

  /**
   * Maps missing auth configuration to HTTP 503 so clients can tell it apart from an invalid token.
   */
  @ExceptionHandler(AuthNotConfiguredException.class)
  public ResponseEntity<Map<String, Object>> handleAuthNotConfigured(
      AuthNotConfiguredException ex, HttpServletRequest request) {
    log.error("Auth not configured at {}: {}", request.getRequestURI(), ex.getMessage());
    return buildError(HttpStatus.SERVICE_UNAVAILABLE, ex.getMessage(), request.getRequestURI());
  }

  /** Maps an invalid argument to HTTP 400. */
  @ExceptionHandler(IllegalArgumentException.class)
  public ResponseEntity<Map<String, Object>> handleBadRequest(
      IllegalArgumentException ex, HttpServletRequest request) {
    return buildError(HttpStatus.BAD_REQUEST, ex.getMessage(), request.getRequestURI());
  }

  /** Bean-validation failures on generated request models are client errors, not 500s. */
  @ExceptionHandler(MethodArgumentNotValidException.class)
  public ResponseEntity<Map<String, Object>> handleValidation(
      MethodArgumentNotValidException ex, HttpServletRequest request) {
    String message =
        ex.getBindingResult().getFieldErrors().stream()
            .map(error -> error.getField() + " " + error.getDefaultMessage())
            .findFirst()
            .orElse("Validation failed");
    return buildError(HttpStatus.BAD_REQUEST, message, request.getRequestURI());
  }

  /** Maps an illegal state, such as a conflicting write, to HTTP 409. */
  @ExceptionHandler(IllegalStateException.class)
  public ResponseEntity<Map<String, Object>> handleIllegalState(
      IllegalStateException ex, HttpServletRequest request) {
    return buildError(HttpStatus.CONFLICT, ex.getMessage(), request.getRequestURI());
  }

  /** Maps any unhandled exception to HTTP 500 without leaking internal details. */
  @ExceptionHandler(Exception.class)
  public ResponseEntity<Map<String, Object>> handleGeneral(
      Exception ex, HttpServletRequest request) {
    log.error("Unhandled exception at {}: {}", request.getRequestURI(), ex.getMessage(), ex);
    return buildError(
        HttpStatus.INTERNAL_SERVER_ERROR, "An unexpected error occurred", request.getRequestURI());
  }

  private ResponseEntity<Map<String, Object>> buildError(
      HttpStatus status, String message, String path) {
    Map<String, Object> body = new LinkedHashMap<>();
    body.put("status", status.value());
    body.put("error", status.getReasonPhrase());
    body.put("message", message);
    body.put("timestamp", Instant.now().toString());
    body.put("path", path);
    return ResponseEntity.status(status).body(body);
  }
}
