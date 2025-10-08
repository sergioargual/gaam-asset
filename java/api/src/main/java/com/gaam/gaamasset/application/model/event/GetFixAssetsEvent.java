package com.gaam.gaamasset.application.model.event;

import com.gaam.gaamasset.application.model.message.GenerateFixAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderMessage;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBase;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = true)
@NoArgsConstructor
public class GetFixAssetsEvent extends DomainEventBase<GenerateFixAssetsMessage>{
    
    public static final long serialVersionUID = 1L;
}
