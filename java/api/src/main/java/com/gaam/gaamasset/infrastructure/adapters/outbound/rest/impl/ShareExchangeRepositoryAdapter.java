package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.ports.outbound.ShareExchangeRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.ShareExchangeJpaRepository;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.ShareholderJpaRepository;

import lombok.AllArgsConstructor;

@Repository
@AllArgsConstructor
public class ShareExchangeRepositoryAdapter implements ShareExchangeRepositoryPort{
    
    private ShareExchangeJpaRepository shareExchangeJpaRepository;
    
    @Override
    public List<ShareExchange> findExchanges(Integer shareholderId) {


        return shareExchangeJpaRepository.findAllActiveShareholders(shareholderId);
    }
    
}
