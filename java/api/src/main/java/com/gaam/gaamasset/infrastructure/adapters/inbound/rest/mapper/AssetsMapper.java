package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.AssetRequestMessage;
import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsRequestMessage;
import com.gaam.gaamasset.domain.entity.FixAssetEntity;
import com.gaam.gaamasset.domain.entity.VariableAssetEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.CreateAssetRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetFromAssetsResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DeleteAssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.FixAssetResponse;

@Mapper(componentModel = "spring")
public interface AssetsMapper {

    @Mapping(target = "id", ignore = true)
    GenerateFixAssetsRequestMessage fixAssetsRequestToCommandMessage(String request);

    @Mapping(target = "assetId", source = "assetId")
    @Mapping(target = "name", source = "name")
    @Mapping(target = "description", source = "description")
    @Mapping(target = "isin", source = "isin")
    @Mapping(target = "ticker", source = "ticker")
    @Mapping(target = "shares", source = "shares")
    FixAssetResponse fixAssetsRequestToResponse(FixAssetEntity fixAssetEntity);

    @Mapping(target = "id", ignore = true)
    GenerateVariableAssetsRequestMessage variableAssetsRequestToCommandMessage(String request);

    @Mapping(target = "assetId", source = "assetId")
    @Mapping(target = "name", source = "name")
    @Mapping(target = "description", source = "description")
    @Mapping(target = "isin", source = "isin")
    @Mapping(target = "ticker", source = "ticker")
    @Mapping(target = "urlWeb", source = "urlWeb")
    @Mapping(target = "shares", source = "shares")
    @Mapping(target = "marketExchange", source = "marketExchange")
    @Mapping(target = "sector", source = "sector")
    @Mapping(target = "assetTypeCod", source = "assetTypeCod")
    AssetFromAssetsResponse assetsRequestToResponse(VariableAssetEntity variableAssetEntity);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "assetId", source = "assetId")
    DeleteAssetRequestMessage deleteAssetRequestToCommandMessage(String assetId);

    @Mapping(target = "assetId", source = "assetId")
    @Mapping(target = "status", source = "status")
    DeleteAssetResponse deleteAssetRequestToResponse(String assetId, String status);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "assetId", source = "assetId")
    AssetRequestMessage getAssetRequestToCommandMessage(String assetId);

    @Mapping(target = "name", source = "name")
    @Mapping(target = "description", source = "description")
    @Mapping(target = "isin", source = "isin")
    @Mapping(target = "ticker", source = "ticker")
    @Mapping(target = "urlWeb", source = "urlWeb")
    @Mapping(target = "shares", source = "shares")
    @Mapping(target = "marketExchange", source = "marketExchange")
    @Mapping(target = "sector", source = "sector")
    CreateAssetRequestMessage createAssetRequestToCommandMessage(CreateAssetRequest createAssetRequest);
    

}
