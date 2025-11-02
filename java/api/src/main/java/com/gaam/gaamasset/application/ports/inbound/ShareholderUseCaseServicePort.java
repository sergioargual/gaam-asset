package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.GenerateTotalSharesCommand;
import com.gaam.gaamasset.application.model.event.GetSharesByShareholderEvent;

/** ShareholderUseCaseServicePort */
public interface ShareholderUseCaseServicePort {
 
    public GetSharesByShareholderEvent handle(@Valid @NotNull final GenerateTotalSharesCommand command);
}
