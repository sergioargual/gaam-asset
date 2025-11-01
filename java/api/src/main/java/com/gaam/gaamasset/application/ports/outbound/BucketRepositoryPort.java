package com.gaam.gaamasset.application.ports.outbound;

import java.util.Optional;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Bucket;

public interface BucketRepositoryPort {

    Optional<Bucket> findById(int bucketId);
}
