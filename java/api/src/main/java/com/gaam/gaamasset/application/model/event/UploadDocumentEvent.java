package com.gaam.gaamasset.application.model.event;

import com.gaam.gaamasset.application.model.message.UploadDocumentMessage;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBase;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = true)
@NoArgsConstructor
public class UploadDocumentEvent extends DomainEventBase<UploadDocumentMessage> {
    
    public static final long serialVersionUID = 1L;
    
}
