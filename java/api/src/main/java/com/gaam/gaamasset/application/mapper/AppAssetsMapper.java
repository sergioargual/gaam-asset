package com.gaam.gaamasset.application.mapper;

import java.util.List;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.DeleteAssetMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateShareInfoRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsRequestMessage;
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
}
