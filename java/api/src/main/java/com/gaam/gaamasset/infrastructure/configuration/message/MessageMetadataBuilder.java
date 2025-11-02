package com.gaam.gaamasset.infrastructure.configuration.message;

import java.time.Instant;

public interface MessageMetadataBuilder {
  MessageMetadataBuilder fromClass(Class<?> clazz);

  MessageMetadataBuilder withTraceId(String traceId);

  MessageMetadataBuilder withSpanId(String spanId);

  MessageMetadataBuilder withTopic(String topic);

  MessageMetadataBuilder withCreatedDate(Instant createdDate);

  MessageMetadataBuilder withLastModifiedDate(Instant lastModifiedDate);

  MessageMetadataBuilder withStartTime(Instant startTime);

  MessageMetadataBuilder withEndTime(Instant endTime);

  MessageMetadata build();
}