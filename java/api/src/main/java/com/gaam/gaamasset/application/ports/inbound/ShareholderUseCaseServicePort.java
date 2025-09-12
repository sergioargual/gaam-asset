package com.gaam.gaamasset.application.ports.inbound;

import java.util.List;
import java.util.Optional;

import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;

/** ShareholderUseCaseServicePort */
@Validated
public interface ShareholderUseCaseServicePort {
 
    /**
     * Get total shares by shareholder
     */
    List<ActiveShareholderEntity> getTotalSharesByShareholder();
}
