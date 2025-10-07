package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.command.GenerateTotalSharesCommand;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderRequestMessage;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholderResponse;

@Mapper(componentModel = "spring")
public interface SharesMapper {

    @Mapping(target = "id", ignore = true)
    GenerateSharesByShareholderRequestMessage toCommandMessage(String request);

    @Mapping(target = "firstName", source = "name")
    @Mapping(target = "totalAmount", source = "totalSharesAmount")
    @Mapping(target = "isLegalEntity", source = "isEntityLegal")
    SharesByShareholderResponse entityToResponse(ActiveShareholderEntity shareholderEntity);
    
}
