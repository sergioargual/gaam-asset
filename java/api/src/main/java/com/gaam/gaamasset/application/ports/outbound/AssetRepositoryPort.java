package com.gaam.gaamasset.application.ports.outbound;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;

import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;

public interface AssetRepositoryPort {
    
    Optional<List<Asset>> findAll();

    Page<Asset> findAll(Specification<Asset> spec, Pageable pageable);

    void deleteById(String assetId);

    Optional<Asset> getById(String assetId);

    Asset createAsset(CreateAssetRequestMessage message);
}
