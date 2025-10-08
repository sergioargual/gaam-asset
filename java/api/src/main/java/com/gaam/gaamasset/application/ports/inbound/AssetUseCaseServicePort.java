package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.GenerateFixAssetsCommand;
import com.gaam.gaamasset.application.model.event.GetFixAssetsEvent;

public interface AssetUseCaseServicePort {

    public GetFixAssetsEvent handle(@Valid @NotNull final GenerateFixAssetsCommand command);
}
