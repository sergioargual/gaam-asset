package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.ports.outbound.ShareTypeRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareType;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.ShareTypeJpaRepository;
import lombok.AllArgsConstructor;

@Repository
@AllArgsConstructor
public class ShareTypeRepositoryAdapter implements ShareTypeRepositoryPort{
    
    private final ShareTypeJpaRepository shareTypeJpaRepository;

    @Override
    public List<ShareType> findAllSharesType() {
        
        List<ShareType> shareTypeList =
        shareTypeJpaRepository.findAll();

        return shareTypeList;
    }
    
}
