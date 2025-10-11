package com.gaam.gaamasset.application.ports.outbound;

import java.util.List;
import java.util.Optional;

import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;

public interface AssetRepositoryPort {
    
    Optional<List<Asset>> findAll();

    void deleteById(String assetId);

    Optional<Asset> getById(String assetId);

    Asset createAsset(CreateAssetRequestMessage message);
}
