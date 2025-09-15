package com.gaam.gaamasset.application.ports.inbound;

import java.util.List;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;

/** ShareholderUseCaseServicePort */
@Validated
public interface ShareholderUseCaseServicePort {
 
    /**
     * Get total shares by shareholder
     */
    List<ActiveShareholderEntity> getTotalSharesByShareholder();
}
