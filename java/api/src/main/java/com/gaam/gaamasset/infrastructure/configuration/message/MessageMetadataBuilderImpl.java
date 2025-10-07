package com.gaam.gaamasset.infrastructure.configuration.message;

import java.time.Instant;
import java.util.Set;

import javax.validation.ConstraintViolation;
import javax.validation.ConstraintViolationException;
import javax.validation.Validation;
import javax.validation.Validator;
import javax.validation.constraints.NotNull;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.gaam.gaamasset.infrastructure.configuration.exceptions.MessagingBuilderRuntimeException;

import lombok.Generated;

public class MessageMetadataBuilderImpl implements MessageMetadataBuilder {
  @Generated
  private static final Logger log = LoggerFactory.getLogger(MessageMetadataBuilderImpl.class);
  @NotNull
  protected Class fromClass = null;
  @NotNull
  protected String traceId = null;
  @NotNull
  protected String spanId = null;
  @NotNull
  protected String topic = null;
  @NotNull
  protected Instant createdDate = null;
  @NotNull
  protected Instant lastModifiedDate = null;
  @NotNull
  protected Instant startTime;
  @NotNull
  protected Instant endTime;

  public MessageMetadataBuilderImpl() {
  }

  public MessageMetadataBuilder fromClass(Class<?> clazz) {
    this.fromClass = clazz;
    return this;
  }

  public MessageMetadataBuilder withTraceId(String traceId) {
    this.traceId = traceId;
    return this;
  }

  public MessageMetadataBuilder withSpanId(String spanId) {
    this.spanId = spanId;
    return this;
  }

  public MessageMetadataBuilder withTopic(String topic) {
    this.topic = topic;
    return this;
  }

  public MessageMetadataBuilder withCreatedDate(Instant createdDate) {
    this.createdDate = createdDate;
    return this;
  }

  public MessageMetadataBuilder withLastModifiedDate(Instant lastModifiedDate) {
    this.lastModifiedDate = lastModifiedDate;
    return this;
  }

  public MessageMetadataBuilder withStartTime(Instant startTime) {
    this.startTime = startTime;
    return this;
  }

  public MessageMetadataBuilder withEndTime(Instant endTime) {
    this.endTime = endTime;
    return this;
  }

  public MessageMetadata build() {
    try {
      this.validateBuilderProperties();
      MessageMetadataBase eventMetadata = new MessageMetadataBase();
      eventMetadata.setMessageClass(this.fromClass.getName());
      eventMetadata.setMessageName(this.fromClass.getSimpleName());
      eventMetadata.setTraceId(this.traceId);
      eventMetadata.setSpanId(this.spanId);
      eventMetadata.setTopic(this.topic);
      eventMetadata.setCreatedDate(this.createdDate);
      eventMetadata.setLastModifiedDate(this.lastModifiedDate);
      eventMetadata.setStartTime(this.startTime);
      eventMetadata.setEndTime(this.endTime);
      return eventMetadata;
    } catch (Exception var2) {
      log.error("[## MessageMetadataBuilderImpl.build] - Error creating MessageEvent, build default", var2);
      throw new MessagingBuilderRuntimeException(var2);
    }
  }

  private void validateBuilderProperties() {
    Validator validator = Validation.buildDefaultValidatorFactory().getValidator();
    Set<ConstraintViolation<MessageMetadataBuilderImpl>> violations = validator.validate(this, new Class[0]);
    if (!violations.isEmpty()) {
      throw new ConstraintViolationException(violations);
    }
  }
}