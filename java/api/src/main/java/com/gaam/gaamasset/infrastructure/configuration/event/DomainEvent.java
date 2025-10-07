package com.gaam.gaamasset.infrastructure.configuration.event;

import java.util.UUID;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageContextMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadata;

public interface DomainEvent<M extends Message<?>> extends Message<UUID> {
    MessageApplicationMetadata getMessageApplicationMetadata();

    void setMessageApplicationMetadata(MessageApplicationMetadata messageApplicationMetadata);

    MessageMetadata getMessageMetadata();

    void setMessageMetadata(MessageMetadata messageMetadata);

    MessageContextMetadata getMessageContextMetadata();

    void setMessageContextMetadata(MessageContextMetadata messageContextMetadata);

    M getMessage();

    void setMessage(M message);
    

    

    
    
}
