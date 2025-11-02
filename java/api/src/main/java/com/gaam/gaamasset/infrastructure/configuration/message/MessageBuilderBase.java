package com.gaam.gaamasset.infrastructure.configuration.message;

import java.time.Instant;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import javax.validation.ConstraintViolation;
import javax.validation.ConstraintViolationException;
import javax.validation.Validation;
import javax.validation.Validator;
import javax.validation.constraints.NotNull;

import org.apache.commons.lang3.ObjectUtils;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.CollectionUtils;

import com.gaam.gaamasset.infrastructure.configuration.platform.ApplicationProperties;

import lombok.Generated;

public class MessageBuilderBase {
  @Generated
  private static final Logger log = LoggerFactory.getLogger(MessageBuilderBase.class);
  protected static final String VALIDATE_MESSAGE = "[## MessageBuilderBase.build] - ";
  protected static final String ERROR_MESSAGE = "pelayo.exceptions.default";
  @NotNull
  protected UUID id = null;
  @NotNull
  protected Class fromClass = null;
  @NotNull
  protected MessageStatus messageStatus = null;
  protected Map<String, String> messageContext;
  protected String topic = null;
  protected Instant startTime;
  protected Instant endTime;

  public MessageBuilderBase() {
  }

  protected void validateBuilderProperties() {
    Validator validator = Validation.buildDefaultValidatorFactory().getValidator();
    Set<ConstraintViolation<MessageBuilderBase>> violations = validator.validate(this, new Class[0]);
    if (!violations.isEmpty()) {
      throw new ConstraintViolationException(violations);
    }
  }

  protected MessageApplicationMetadata createEventApplicationMetadata() {
    if (null != MessagingContext.getInstance() && null != MessagingContext.getInstance().getBeanFactory()) {
      MessagingApplicationInfoBuilder messagingApplicationInfoBuilder = (MessagingApplicationInfoBuilder)MessagingContext.getInstance().getBeanFactory().getBean("messagingApplicationInfoBuilder");
      ApplicationProperties applicationProperties = messagingApplicationInfoBuilder.build();
      return (new MessageApplicationMetadataBuilderImpl()).withDomain(applicationProperties.getDomain()).withApplicationName(applicationProperties.getName()).withApplicationVersion(applicationProperties.getVersion()).build();
    } else {
      return new MessageApplicationMetadataBase();
    }
  }

  protected MessageMetadata createEventMetadata() {
    if (null != MessagingContext.getInstance() && null != MessagingContext.getInstance().getBeanFactory()) {
      MessagingTraceBuilder messagingTraceBuilder = (MessagingTraceBuilder)MessagingContext.getInstance().getBeanFactory().getBean("messagingTraceBuilder");
      if (StringUtils.isBlank(this.topic)) {
        this.topic = "not-assigned";
      }

      if (ObjectUtils.isEmpty(this.startTime)) {
        this.startTime = Instant.now();
      }

      if (ObjectUtils.isEmpty(this.endTime)) {
        this.endTime = Instant.now();
      }

      MessageTrace messagingTrace = messagingTraceBuilder.build();
      return (new MessageMetadataBuilderImpl()).fromClass(this.fromClass).withTraceId(messagingTrace.getTraceId()).withSpanId(messagingTrace.getSpanId()).withTopic(this.topic).withCreatedDate(Instant.now()).withLastModifiedDate(Instant.now()).withStartTime(this.startTime).withEndTime(this.endTime).build();
    } else {
      MessageMetadataBase eventMetadata = new MessageMetadataBase();
      eventMetadata.setMessageName(this.fromClass.getName());
      eventMetadata.setCreatedDate(Instant.now());
      eventMetadata.setLastModifiedDate(Instant.now());
      return eventMetadata;
    }
  }

  protected MessageContextMetadata createEventContextMetadata() {
    MessageContextMetadataBase eventContextMetadata = new MessageContextMetadataBase();
    eventContextMetadata.setMessageStatus(this.messageStatus);
    if (!CollectionUtils.isEmpty(this.messageContext)) {
      eventContextMetadata.setContext(this.messageContext);
    }

    return eventContextMetadata;
  }
}