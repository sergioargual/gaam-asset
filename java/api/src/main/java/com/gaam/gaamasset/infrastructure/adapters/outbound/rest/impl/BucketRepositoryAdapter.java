package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.Optional;

import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.ports.outbound.BucketRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Bucket;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.BucketJpaRepository;

import lombok.AllArgsConstructor;

@Repository
@AllArgsConstructor
public class BucketRepositoryAdapter implements BucketRepositoryPort{
   
    private BucketJpaRepository bucketJpaRepository;

    @Override
    public Optional<Bucket> findById(int bucketId) {
        
        return bucketJpaRepository.findById(bucketId);
    }
}
