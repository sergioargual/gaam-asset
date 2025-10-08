package com.gaam.gaamasset.application.ports.inbound;

import java.util.List;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.model.command.GenerateTotalSharesCommand;
import com.gaam.gaamasset.application.model.event.GetSharesByShareholderEvent;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;

/** ShareholderUseCaseServicePort */
public interface ShareholderUseCaseServicePort {
 
    public GetSharesByShareholderEvent handle(@Valid @NotNull final GenerateTotalSharesCommand command);
}
