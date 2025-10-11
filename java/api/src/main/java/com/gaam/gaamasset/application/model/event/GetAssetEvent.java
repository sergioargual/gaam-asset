package com.gaam.gaamasset.application.model.event;

import com.gaam.gaamasset.application.model.message.DeleteAssetMessage;
import com.gaam.gaamasset.application.model.message.GetAssetMessage;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBase;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = true)
@NoArgsConstructor
public class GetAssetEvent extends DomainEventBase<GetAssetMessage> {
    
    public static final long serialVersionUID = 1L;
}
