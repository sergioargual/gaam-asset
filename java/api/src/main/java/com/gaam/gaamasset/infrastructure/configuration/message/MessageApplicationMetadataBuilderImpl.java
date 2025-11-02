package com.gaam.gaamasset.infrastructure.configuration.message;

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

public class MessageApplicationMetadataBuilderImpl implements MessageApplicationMetadataBuilder {
  @Generated
  private static final Logger log = LoggerFactory.getLogger(MessageApplicationMetadataBuilderImpl.class);
  @NotNull
  protected String domain = null;
  @NotNull
  protected String applicationName = null;
  @NotNull
  protected String applicationVersion = null;

  public MessageApplicationMetadataBuilderImpl() {
  }

  public MessageApplicationMetadataBuilder withDomain(String domain) {
    this.domain = domain;
    return this;
  }

  public MessageApplicationMetadataBuilder withApplicationName(String applicationName) {
    this.applicationName = applicationName;
    return this;
  }

  public MessageApplicationMetadataBuilder withApplicationVersion(String applicationVersion) {
    this.applicationVersion = applicationVersion;
    return this;
  }

  public MessageApplicationMetadata build() {
    try {
      this.validateBuilderProperties();
      MessageApplicationMetadataBase eventApplicationMetadata = new MessageApplicationMetadataBase();
      eventApplicationMetadata.setDomain(this.domain);
      eventApplicationMetadata.setAppName(this.applicationName);
      eventApplicationMetadata.setAppVersion(this.applicationVersion);
      return eventApplicationMetadata;
    } catch (Exception var2) {
      log.error("[## MessageApplicationMetadataBuilderImpl.build] - Error creating MessageEvent, build default", var2);
      throw new MessagingBuilderRuntimeException(var2);
    }
  }

  private void validateBuilderProperties() {
    Validator validator = Validation.buildDefaultValidatorFactory().getValidator();
    Set<ConstraintViolation<MessageApplicationMetadataBuilderImpl>> violations = validator.validate(this, new Class[0]);
    if (!violations.isEmpty()) {
      throw new ConstraintViolationException(violations);
    }
  }
}