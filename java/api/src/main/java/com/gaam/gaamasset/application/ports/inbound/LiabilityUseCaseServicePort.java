package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.LiabilityFilterAndPaginationCommand;
import com.gaam.gaamasset.application.model.event.LiabilityFilterAndPaginationEvent;

public interface LiabilityUseCaseServicePort {
    
    public LiabilityFilterAndPaginationEvent handle(@Valid @NotNull final LiabilityFilterAndPaginationCommand command);
}
