package com.gaam.gaamasset.application.mapper;

import java.util.List;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderRequestMessage;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;

@Mapper(componentModel = "spring")
public interface GenerateSharesMapper {
    @Mapping(target = "activeShareholderList", source = "list")
    GenerateSharesByShareholderMessage toEventMessage(
        GenerateSharesByShareholderRequestMessage message,
        List<ActiveShareholderEntity> list);
}
