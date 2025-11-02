package com.gaam.gaamasset.infrastructure.configuration.message;

import java.io.Serializable;
import java.time.Instant;

public interface MessageMetadata extends Serializable {
  String getMessageClass();

  String getMessageName();

  String getTraceId();

  String getSpanId();

  String getTopic();

  Instant getCreatedDate();

  Instant getLastModifiedDate();

  Instant getStartTime();

  Instant getEndTime();

  void setMessageClass(String messageClass);

  void setMessageName(String messageName);

  void setTraceId(String traceId);

  void setSpanId(String spanId);

  void setTopic(String topic);

  void setCreatedDate(Instant createdDate);

  void setLastModifiedDate(Instant lastModifiedDate);

  void setStartTime(Instant startTime);

  void setEndTime(Instant endTime);
}
