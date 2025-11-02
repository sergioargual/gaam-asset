package com.gaam.gaamasset.application.ports.outbound;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;

import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Liability;

public interface LiabilityRepositoryPort {

    Optional<List<Liability>> findAll();

    Page<Liability> findAll(Specification<Liability> spec, Pageable pageable);
}
