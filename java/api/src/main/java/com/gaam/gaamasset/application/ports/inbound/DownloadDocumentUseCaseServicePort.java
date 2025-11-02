package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.DownloadDocumentCommand;
import com.gaam.gaamasset.application.model.command.RetrieveDocumentCommand;
import com.gaam.gaamasset.application.model.event.DownloadDocumentEvent;
import com.gaam.gaamasset.application.model.event.RetrieveDocumentEvent;

public interface DownloadDocumentUseCaseServicePort {

    public RetrieveDocumentEvent handle(@Valid @NotNull final RetrieveDocumentCommand command) throws Exception;

    public DownloadDocumentEvent handle(@Valid @NotNull final DownloadDocumentCommand command) throws Exception;
}
