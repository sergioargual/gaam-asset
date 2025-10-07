package com.gaam.gaamasset.infrastructure.configuration.exceptions;

public class MessagingBuilderRuntimeException extends RuntimeException {
  public MessagingBuilderRuntimeException() {
  }

  public MessagingBuilderRuntimeException(String message) {
    super(message);
  }

  public MessagingBuilderRuntimeException(String message, Throwable cause) {
    super(message, cause);
  }

  public MessagingBuilderRuntimeException(Throwable cause) {
    super(cause);
  }
    
}
