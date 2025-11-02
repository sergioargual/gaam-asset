package com.gaam.gaamasset.infrastructure.configuration.command;

import java.util.UUID;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;

public interface CommandBuilder<T, M extends Message<?>> {
    CommandBuilder<T, M> withId(UUID id);

    CommandBuilder<T, M> withMessage(M message);

    CommandBuilder<T, M> fromClass(Class<?> clazz);

    CommandBuilder<T, M> withMessageStatus(MessageStatus messageStatus);

    CommandBuilder<T, M> withTopic(String topic);
    T build();
    
}
