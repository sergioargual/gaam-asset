package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsRequestMessage;

@Mapper(componentModel = "spring")
public interface LiabilityMapper {
    
    @Mapping(target = "id", ignore = true)
    GenerateVariableAssetsRequestMessage liabilityRequestToCommandMessage(String request);

}
