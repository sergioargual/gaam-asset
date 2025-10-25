package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.ports.outbound.AssetRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.LiabilityRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Liability;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.AssetJpaRepository;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.LiabilityJpaRepository;

import lombok.AllArgsConstructor;

@Repository
@AllArgsConstructor
public class LiabilityRepositoryAdapter implements LiabilityRepositoryPort{
    
    private LiabilityJpaRepository liabilityJpaRepository;

    @Override
    public Optional<List<Liability>> findAll() {
        
        Optional<List<Liability>> liabilityList = Optional.of(liabilityJpaRepository.findAll());

        return liabilityList;
    }

    @Override
    public Page<Liability> findAll(Specification<Liability> spec, Pageable pageable) {
        
        return liabilityJpaRepository.findAll(Specification.where(spec), pageable);

    }
   
}
