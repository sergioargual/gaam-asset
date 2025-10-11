package com.gaam.gaamasset.application.mapper;

import java.util.List;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.AssetRequestMessage;
import com.gaam.gaamasset.application.model.message.CreateAssetMessage;
import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateShareInfoRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsRequestMessage;
import com.gaam.gaamasset.application.model.message.GetAssetMessage;
import com.gaam.gaamasset.domain.entity.AssetEntity;
import com.gaam.gaamasset.domain.entity.FixAssetEntity;
import com.gaam.gaamasset.domain.entity.VariableAssetEntity;

@Mapper(componentModel = "spring")
public interface AppAssetsMapper {
    
    @Mapping(target = "fixAssetEntities", source = "list")
    GenerateFixAssetsMessage fixAssetRequestToEventMessage(
        GenerateFixAssetsRequestMessage message,
        List<FixAssetEntity> list);

    @Mapping(target = "variableAssetEntities", source = "list")
    GenerateVariableAssetsMessage variableAssetRequestToEventMessage(
        GenerateVariableAssetsRequestMessage message,
        List<VariableAssetEntity> list);

    @Mapping(target = "assetId", source = "assetId")
    DeleteAssetMessage deleteAssetRequestToEventMessage(
        DeleteAssetRequestMessage message,
        String assetId);

    @Mapping(target = "assetId", source = "assetEntity.assetId")
    @Mapping(target = "name", source = "assetEntity.name")
    @Mapping(target = "description", source = "assetEntity.description")
    @Mapping(target = "sector", source = "assetEntity.sector")
    @Mapping(target = "isin", source = "assetEntity.isin")
    @Mapping(target = "ticker", source = "assetEntity.ticker")
    @Mapping(target = "urlWeb", source = "assetEntity.urlWeb")
    @Mapping(target = "shares", source = "assetEntity.shares")
    @Mapping(target = "marketExchange", source = "assetEntity.marketExchange")
    @Mapping(target = "asset_type_cod", source = "assetEntity.asset_type_cod")
    GetAssetMessage getAssetRequestToEventMessage(
        AssetRequestMessage message,
        AssetEntity assetEntity);

    @Mapping(target = "assetId", source = "assetEntity.assetId")
    @Mapping(target = "name", source = "assetEntity.name")
    @Mapping(target = "description", source = "assetEntity.description")
    @Mapping(target = "sector", source = "assetEntity.sector")
    @Mapping(target = "isin", source = "assetEntity.isin")
    @Mapping(target = "ticker", source = "assetEntity.ticker")
    @Mapping(target = "urlWeb", source = "assetEntity.urlWeb")
    @Mapping(target = "shares", source = "assetEntity.shares")
    @Mapping(target = "marketExchange", source = "assetEntity.marketExchange")
    @Mapping(target = "assetTypeCod", source = "assetEntity.asset_type_cod")
    CreateAssetMessage createAssetRequestToEventMessage(
        CreateAssetRequestMessage message, 
        AssetEntity assetEntity);

}
