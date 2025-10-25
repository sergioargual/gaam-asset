package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsRequestMessage;
import com.gaam.gaamasset.domain.entity.LiabilityDomainEntity;
import com.gaam.gaamasset.domain.entity.VariableAssetEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.VariableAssetResponse;

@Mapper(componentModel = "spring")
public interface LiabilityMapper {
    
    @Mapping(target = "id", ignore = true)
    GenerateVariableAssetsRequestMessage liabilityRequestToCommandMessage(String request);

}
