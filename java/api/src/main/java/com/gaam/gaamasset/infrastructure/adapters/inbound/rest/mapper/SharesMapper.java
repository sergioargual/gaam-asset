package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.GenerateShareInfoRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderRequestMessage;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.ShareTypeResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholderResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesTypeResponse;

@Mapper(componentModel = "spring")
public interface SharesMapper {

    @Mapping(target = "id", ignore = true)
    GenerateSharesByShareholderRequestMessage sharesByShareholderRequestToCommandMessage(String request);

    @Mapping(target = "id", ignore = true)
    GenerateShareInfoRequestMessage shareInfoRequestToCommandMessage(String request);

    @Mapping(target = "firstName", source = "name")
    @Mapping(target = "totalAmount", source = "totalSharesAmount")
    @Mapping(target = "isLegalEntity", source = "isEntityLegal")
    SharesByShareholderResponse activeShareholderEntityToResponse(ActiveShareholderEntity shareholderEntity);

    @Mapping(target = "name", source = "name")
    @Mapping(target = "voteRigth", source = "voteRigth")
    @Mapping(target = "marketTotalAmount", source = "marketTotalAmount")
    ShareTypeResponse shareInfoOnTheMarketEntityToResponse(ShareInfoOnTheMarketEntity shareInfoOnTheMarketEntity);
    
}
