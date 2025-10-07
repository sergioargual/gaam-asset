package com.gaam.gaamasset.infrastructure.configuration.message;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

public enum MessageStatus implements Serializable {
  PENDING("pending"),
  DONE("done"),
  ERROR("error");

  private static final long serialVersionUID = 887654509986844556L;
  private static final Map<String, MessageStatus> valueNameMap = new HashMap();
  private final String type;

  private MessageStatus(String type) {
    this.type = type;
  }

  public String getType() {
    return this.type;
  }

  public static MessageStatus fromValue(final String value) {
    MessageStatus errorType = (MessageStatus)valueNameMap.get(value);
    if (errorType == null) {
      throw new IllegalArgumentException(String.format("Value %s doesn't match any enum entry of ServiceType.", value));
    } else {
      return errorType;
    }
  }

  static {
    valueNameMap.put("pending", PENDING);
    valueNameMap.put("done", DONE);
    valueNameMap.put("error", ERROR);
  }
}
