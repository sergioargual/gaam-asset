package com.gaam.gaamasset.application.mapper;

import java.util.List;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.GenerateShareInfoMessage;
import com.gaam.gaamasset.application.model.message.GenerateShareInfoRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderRequestMessage;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;

@Mapper(componentModel = "spring")
public interface GenerateSharesMapper {
    
    @Mapping(target = "activeShareholderList", source = "list")
    GenerateSharesByShareholderMessage sharesByShareholderRequestToEventMessage(
        GenerateSharesByShareholderRequestMessage message,
        List<ActiveShareholderEntity> list);

    @Mapping(target = "shareInfoOnTheMarketEntities", source = "list")
    GenerateShareInfoMessage shareInfoRequestToEventMessage(
        GenerateShareInfoRequestMessage message,
        List<ShareInfoOnTheMarketEntity> list);
}
