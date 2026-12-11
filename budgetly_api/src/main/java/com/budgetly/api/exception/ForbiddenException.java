package com.budgetly.api.exception;

/** Thrown when an authenticated caller is not allowed to perform the requested action. */
public class ForbiddenException extends RuntimeException {
  /** Creates the exception with a message explaining why the action is forbidden. */
  public ForbiddenException(String message) {
    super(message);
  }
}
