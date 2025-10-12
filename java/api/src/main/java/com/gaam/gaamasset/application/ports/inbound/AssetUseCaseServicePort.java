package com.gaam.gaamasset.application.ports.inbound;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.application.model.command.CreateAssetCommand;
import com.gaam.gaamasset.application.model.command.DeleteAssetCommand;
import com.gaam.gaamasset.application.model.command.FilterAndPaginationCommand;
import com.gaam.gaamasset.application.model.command.GenerateFixAssetsCommand;
import com.gaam.gaamasset.application.model.command.GenerateVariableAssetsCommand;
import com.gaam.gaamasset.application.model.command.GetAssetCommand;
import com.gaam.gaamasset.application.model.event.CreateAssetEvent;
import com.gaam.gaamasset.application.model.event.DeleteAssetEvent;
import com.gaam.gaamasset.application.model.event.FilterAndPaginationEvent;
import com.gaam.gaamasset.application.model.event.GetAssetEvent;
import com.gaam.gaamasset.application.model.event.GetFixAssetsEvent;
import com.gaam.gaamasset.application.model.event.GetVariableAssetsEvent;

public interface AssetUseCaseServicePort {

    public GetFixAssetsEvent handle(@Valid @NotNull final GenerateFixAssetsCommand command);

    public FilterAndPaginationEvent handle(@Valid @NotNull final FilterAndPaginationCommand command);

    public DeleteAssetEvent handle(@Valid @NotNull final DeleteAssetCommand command);

    public GetAssetEvent handle(@Valid @NotNull final GetAssetCommand command);

    public CreateAssetEvent handle(@Valid @NotNull final CreateAssetCommand command);
}
