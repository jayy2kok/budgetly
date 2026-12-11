package com.budgetly.api.controller;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;

/** Shared helpers for extracting authentication context in REST controllers. */
public class ControllerUtils {

  private ControllerUtils() {}

  /** Returns the authenticated principal's user id from the security context. */
  public static String getCurrentUserId() {
    Authentication auth = SecurityContextHolder.getContext().getAuthentication();
    if (auth != null && auth.getPrincipal() instanceof UserDetails userDetails) {
      return userDetails.getUsername();
    }
    throw new IllegalStateException("No authenticated user in context");
  }
}
