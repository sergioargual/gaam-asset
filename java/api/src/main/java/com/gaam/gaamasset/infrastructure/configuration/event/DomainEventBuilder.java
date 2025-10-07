package com.gaam.gaamasset.infrastructure.configuration.event;

import java.time.Instant;
import java.util.Map;
import java.util.UUID;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;

public interface DomainEventBuilder<T, M extends Message<?>> {

    DomainEventBuilder<T, M> fromClass(Class<?> clazz);

    DomainEventBuilder<T, M> withId(UUID id);

    DomainEventBuilder<T, M> withMessage(M message);

    DomainEventBuilder<T, M> withMessageStatus(MessageStatus status);

    DomainEventBuilder<T, M> withMessageContext(Map<String, String> context);

    DomainEventBuilder<T, M> withTopic(String topic);

    DomainEventBuilder<T, M> withStartTime(Instant startTime);

    DomainEventBuilder<T, M> withEndTime(Instant endTime);

    T build();

}
