package com.budgetly.api.exception;

/** Thrown when a requested domain resource does not exist. */
public class ResourceNotFoundException extends RuntimeException {
  /** Creates the exception with the given message. */
  public ResourceNotFoundException(String message) {
    super(message);
  }

  /** Creates the exception for the resource of the given type and id. */
  public ResourceNotFoundException(String resource, String id) {
    super(resource + " not found with id: " + id);
  }
}
