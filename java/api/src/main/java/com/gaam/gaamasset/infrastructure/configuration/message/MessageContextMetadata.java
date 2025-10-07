package com.gaam.gaamasset.infrastructure.configuration.message;


import java.util.Map;

public interface MessageContextMetadata {
  MessageStatus getMessageStatus();

  Map<String, String> getContext();

  void setMessageStatus(MessageStatus messageStatus);

  void setContext(Map<String, String> context);
}
