package com.gaam.gaamasset.application.ports.outbound;

import java.util.List;
import java.util.Optional;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;

public interface ShareholderRepositoryPort {
    
    List<Integer> findAllShareholdersId();

    Optional<Shareholder> findById(Integer id);

    
}
