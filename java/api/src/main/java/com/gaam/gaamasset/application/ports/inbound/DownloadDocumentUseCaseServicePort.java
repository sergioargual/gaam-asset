package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.DownloadDocumentCommand;
import com.gaam.gaamasset.application.model.event.DownloadDocumentEvent;

public interface DownloadDocumentUseCaseServicePort {

    public DownloadDocumentEvent handle(@Valid @NotNull final DownloadDocumentCommand command) throws Exception;
}
