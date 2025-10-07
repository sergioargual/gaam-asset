package com.gaam.gaamasset.infrastructure.configuration.exceptions;

public class MessagingCommandRuntimeException extends RuntimeException {
  private static final long serialVersionUID = 1L;
  
    public MessagingCommandRuntimeException() {
  }

  public MessagingCommandRuntimeException(String detail) {
    super(detail);
  }

  public MessagingCommandRuntimeException(String detail, Throwable cause) {
    super(detail, cause);
  }

  public MessagingCommandRuntimeException(Throwable cause) {
    super(cause);
  }
    
}
