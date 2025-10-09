package com.gaam.gaamasset.application.model.event;

import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsMessage;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBase;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = true)
@NoArgsConstructor
public class GetVariableAssetsEvent extends DomainEventBase<GenerateVariableAssetsMessage>{
 
    public static final long serialVersionUID = 1L;
}
