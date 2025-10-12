package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.constant.AssetTypeEnum;
import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.application.ports.outbound.AssetRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.AssetJpaRepository;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.ShareExchangeJpaRepository;

import lombok.AllArgsConstructor;

@Repository
@AllArgsConstructor
public class AssetRepositoryAdapter implements AssetRepositoryPort {
    
    private AssetJpaRepository assetJpaRepository;
    
    @Override
    public Optional<List<Asset>> findAll() {

        Optional<List<Asset>> assetList = Optional.of(assetJpaRepository.findAll());

        return assetList;
    }

    @Override
    public void deleteById(String assetId) {
        
        try {
            Integer id = Integer.parseInt(assetId);
            assetJpaRepository.deleteById(id);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("ID inválido: " + assetId);
        }
    }

    @Override
    public Optional<Asset> getById(String assetId) {
        
        try {
            Integer id = Integer.parseInt(assetId);
            Optional<Asset> optAsset = assetJpaRepository.findById(id);
            return optAsset;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("ID inválido: " + assetId);
        }
    }

    @Override
    public Asset createAsset(CreateAssetRequestMessage message) {

        Asset asset = new Asset();
        asset.setName(message.getName());
        asset.setDescription(message.getDescription());
        asset.setIsin(message.getIsin());
        asset.setMarketExchange(message.getMarketExchange());
        asset.setSector(message.getSector());
        asset.setTicker(message.getTicker());
        asset.setUrlWeb(message.getUrlWeb());
        asset.setAssetTypeCod(message.getAssetTypeCod());
        asset.setTotalEquity(Integer.parseInt(message.getShares()));

        try {
            Asset assetSaved = assetJpaRepository.save(asset);
            return assetSaved;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("ERROR: " + e.getMessage());
        }
    }

    @Override
    public Page<Asset> findAll(Specification<Asset> spec, Pageable pageable) {
        
        Page<Asset> pageAsset = assetJpaRepository.findAll(
            Specification.where(spec)
                .and((root, query, cb) -> 
                    cb.equal(root.get("assetTypeCod"), AssetTypeEnum.VARIABLE.getAssetTypeCod())),
            pageable
        );
        return pageAsset;

        

    }

}   
