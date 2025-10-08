package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.model.command.GenerateShareInfoCommand;
import com.gaam.gaamasset.application.model.event.GetSharesInfoEvent;

@Validated
public interface ShareTypeUseCaseServicePort {
   
    public GetSharesInfoEvent handle(@Valid @NotNull final GenerateShareInfoCommand command);

}
