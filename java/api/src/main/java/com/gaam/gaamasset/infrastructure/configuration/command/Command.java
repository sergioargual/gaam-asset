package com.gaam.gaamasset.infrastructure.configuration.command;

import java.util.UUID;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadata;

public interface Command<M extends Message<?>> extends Message<UUID> {
    
    MessageApplicationMetadata getMessageApplicationMetadata();
    
    MessageMetadata getMessageMetadata();
    
    M getMessage();
    
    void setMessageApplicationMetadata(MessageApplicationMetadata messageApplicationMetadata);
    
    void setMessageMetadata(MessageMetadata messageMetadata);
    
    void setMessage(M message);
}
