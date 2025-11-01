package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.UploadDocumentCommand;
import com.gaam.gaamasset.application.model.event.UploadDocumentEvent;

public interface UploadDocumentUseCaseServicePort {
    
    public UploadDocumentEvent handle(@Valid @NotNull final UploadDocumentCommand command) throws Exception;
}
