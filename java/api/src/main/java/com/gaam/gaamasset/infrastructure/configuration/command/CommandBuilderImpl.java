package com.gaam.gaamasset.infrastructure.configuration.command;

import java.time.Instant;
import java.util.UUID;
import javax.validation.constraints.NotNull;
import lombok.Generated;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.gaam.gaamasset.infrastructure.configuration.exceptions.MessagingCommandRuntimeException;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadataBase;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadataBase;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageTrace;
import com.gaam.gaamasset.infrastructure.configuration.message.MessagingApplicationInfoBuilder;
import com.gaam.gaamasset.infrastructure.configuration.message.MessagingContext;
import com.gaam.gaamasset.infrastructure.configuration.message.MessagingTraceBuilder;
import com.gaam.gaamasset.infrastructure.configuration.platform.ApplicationProperties;

public class CommandBuilderImpl<T, M extends Message<?>> implements CommandBuilder<T, M> {
  @Generated
  private static final Logger log = LoggerFactory.getLogger(CommandBuilderImpl.class);
  @NotNull
  protected UUID id = null;
  @NotNull
  protected M message = null;
  @NotNull
  protected Class<?> fromClass = null;
  @NotNull
  protected MessageStatus messageStatus;
  @NotNull
  protected String topic;

  public CommandBuilderImpl() {
  }

  public CommandBuilder<T, M> withId(UUID id) {
    this.id = id;
    return this;
  }

  public CommandBuilder<T, M> withMessage(M message) {
    this.message = message;
    return this;
  }

  public CommandBuilder<T, M> fromClass(Class<?> clazz) {
    this.fromClass = clazz;
    return this;
  }

  public CommandBuilder<T, M> withMessageStatus(MessageStatus messageStatus) {
    this.messageStatus = messageStatus;
    return this;
  }

  public CommandBuilder<T, M> withTopic(String topic) {
    this.topic = topic;
    return this;
  }

  private void validateBuilderProperties() {
    if (this.id == null) {
      throw new MessagingCommandRuntimeException("## CommandBuilderImpl.build] - id cannot be null");
    } else if (this.message == null) {
      throw new MessagingCommandRuntimeException("## CommandBuilderImpl.build] - message cannot be null");
    } else if (this.fromClass == null) {
      throw new MessagingCommandRuntimeException("## CommandBuilderImpl.build] - fromClass cannot be null");
    }
  }

  public T build() {
    try {
      this.validateBuilderProperties();
      Command<M> command = (Command)this.fromClass.getConstructor().newInstance();
      command.setId(this.id);
      command.setMessageApplicationMetadata(this.createCommandApplicationMetadata());
      command.setMessageMetadata(this.createCommandMetadata());
      command.setMessage(this.message);
      return (T) command;
    } catch (Exception var2) {
      log.error("[## CommandBuilderImpl.build] - Error creating MessageCommand, build default", var2);
      throw new MessagingCommandRuntimeException(var2);
    }
  }

  private MessageApplicationMetadata createCommandApplicationMetadata() {
    if (null != MessagingContext.getInstance() && null != MessagingContext.getInstance().getBeanFactory()) {
      MessagingApplicationInfoBuilder messagingApplicationInfoBuilder = (MessagingApplicationInfoBuilder)MessagingContext.getInstance().getBeanFactory().getBean("messagingApplicationInfoBuilder");
      ApplicationProperties applicationProperties = messagingApplicationInfoBuilder.build();
      MessageApplicationMetadataBase commandApplicationMetadata = new MessageApplicationMetadataBase();
      commandApplicationMetadata.setAppVersion(applicationProperties.getVersion());
      commandApplicationMetadata.setAppName(applicationProperties.getName());
      commandApplicationMetadata.setDomain(applicationProperties.getDomain());
      return commandApplicationMetadata;
    } else {
      return new MessageApplicationMetadataBase();
    }
  }

  private MessageMetadata createCommandMetadata() {
    if (null != MessagingContext.getInstance() && null != MessagingContext.getInstance().getBeanFactory()) {
      MessagingTraceBuilder messagingTraceBuilder = (MessagingTraceBuilder)MessagingContext.getInstance().getBeanFactory().getBean("messagingTraceBuilder");
      if (StringUtils.isBlank(this.topic)) {
        this.topic = "not-assigned";
      }

      MessageTrace messagingTrace = messagingTraceBuilder.build();
      MessageMetadataBase commandMetadata = new MessageMetadataBase();
      commandMetadata.setCreatedDate(Instant.now());
      commandMetadata.setLastModifiedDate(Instant.now());
      commandMetadata.setMessageClass(this.fromClass.getName());
      commandMetadata.setSpanId(messagingTrace.getSpanId());
      commandMetadata.setTraceId(messagingTrace.getTraceId());
      commandMetadata.setEndTime(Instant.now());
      commandMetadata.setEndTime(Instant.now());
      commandMetadata.setMessageName(this.fromClass.getSimpleName());
      if (StringUtils.isBlank(this.topic)) {
        this.topic = "not-assigned";
      }

      commandMetadata.setTopic(this.topic);
      return commandMetadata;
    } else {
      MessageMetadataBase commandMetadata = new MessageMetadataBase();
      commandMetadata.setMessageName(this.fromClass.getName());
      commandMetadata.setCreatedDate(Instant.now());
      commandMetadata.setLastModifiedDate(Instant.now());
      return commandMetadata;
    }
  }
}