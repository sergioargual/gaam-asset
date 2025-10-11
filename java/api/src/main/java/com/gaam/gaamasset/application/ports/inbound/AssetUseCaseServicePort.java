package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.DeleteAssetCommand;
import com.gaam.gaamasset.application.model.command.GenerateFixAssetsCommand;
import com.gaam.gaamasset.application.model.command.GenerateVariableAssetsCommand;
import com.gaam.gaamasset.application.model.command.GetAssetCommand;
import com.gaam.gaamasset.application.model.event.DeleteAssetEvent;
import com.gaam.gaamasset.application.model.event.GetAssetEvent;
import com.gaam.gaamasset.application.model.event.GetFixAssetsEvent;
import com.gaam.gaamasset.application.model.event.GetVariableAssetsEvent;

public interface AssetUseCaseServicePort {

    public GetFixAssetsEvent handle(@Valid @NotNull final GenerateFixAssetsCommand command);

    public GetVariableAssetsEvent handle(@Valid @NotNull final GenerateVariableAssetsCommand command);

    public DeleteAssetEvent handle(@Valid @NotNull DeleteAssetCommand command);

    public GetAssetEvent handle(@Valid @NotNull GetAssetCommand command);
}
