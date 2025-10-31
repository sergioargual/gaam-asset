package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.application.model.message.AssetRequestMessage;
import com.gaam.gaamasset.application.model.message.UploadDocumentRequestMessage;

@Mapper(componentModel = "spring")
public interface DocumentMapper {
    
    @Mapping(target = "id", ignore = true)
    @Mapping(target = "inputfileRequest", source = "inputfileRequest")
    UploadDocumentRequestMessage toCommandMessage(MultipartFile inputfileRequest);
}
