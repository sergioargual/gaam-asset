package com.gaam.gaamasset.infrastructure.configuration.event;

import com.gaam.gaamasset.infrastructure.configuration.exceptions.MessagingBuilderRuntimeException;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageBuilderBase;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;

import java.time.Instant;
import java.util.Map;
import java.util.UUID;
import javax.validation.constraints.NotNull;
import lombok.Generated;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class DomainEventBuilderImpl<T, M extends Message<?>> extends MessageBuilderBase implements DomainEventBuilder<T, M> {
  @Generated
  private static final Logger log = LoggerFactory.getLogger(DomainEventBuilderImpl.class);
  @NotNull
  protected M message = null;

  public DomainEventBuilderImpl() {
  }

  public DomainEventBuilder<T, M> withId(UUID id) {
    this.id = id;
    return this;
  }

  public DomainEventBuilder<T, M> withMessage(M message) {
    this.message = message;
    return this;
  }

  public DomainEventBuilder<T, M> fromClass(Class<?> clazz) {
    this.fromClass = clazz;
    return this;
  }

  public DomainEventBuilder<T, M> withMessageStatus(MessageStatus messageStatus) {
    this.messageStatus = messageStatus;
    return this;
  }

  public DomainEventBuilder<T, M> withMessageContext(Map<String, String> messageContext) {
    this.messageContext = messageContext;
    return this;
  }

  public DomainEventBuilder<T, M> withTopic(String topic) {
    this.topic = topic;
    return this;
  }

  public DomainEventBuilder<T, M> withStartTime(Instant startTime) {
    this.startTime = startTime;
    return this;
  }

  public DomainEventBuilder<T, M> withEndTime(Instant endTime) {
    this.endTime = endTime;
    return this;
  }

  public T build() {
    try {
      T event = (T) this.fromClass.getConstructor().newInstance();
      return this.buildMessage(event, this.message);
    } catch (Exception var2) {
      log.error(String.format("%s Error creating DomainErrorEvent, build default", "[## MessageBuilderBase.build] - "), var2);
      throw new MessagingBuilderRuntimeException(var2);
    }
  }

  protected T buildMessage(T event, M message) {
    this.validateBuilderProperties();
    DomainEvent<M> domainEvent = (DomainEvent)event;
    domainEvent.setId(this.id);
    domainEvent.setMessage(message);
    domainEvent.setMessageApplicationMetadata(this.createEventApplicationMetadata());
    domainEvent.setMessageMetadata(this.createEventMetadata());
    domainEvent.setMessageContextMetadata(this.createEventContextMetadata());
    return event;
  }
}

