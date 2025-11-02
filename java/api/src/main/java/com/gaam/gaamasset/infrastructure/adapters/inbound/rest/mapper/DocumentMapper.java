package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import javax.servlet.http.HttpServletResponse;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.application.model.message.DownloadDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.RetrieveDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.UploadDocumentRequestMessage;
import com.gaam.gaamasset.domain.entity.DocumentDomainEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.DocumentFilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentResponse;

@Mapper(componentModel = "spring")
public interface DocumentMapper {
    
    @Mapping(target = "id", ignore = true)
    @Mapping(target = "inputfileRequest", source = "inputfileRequest")
    UploadDocumentRequestMessage toCommandMessage(MultipartFile inputfileRequest);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "filters", source = "filters")
    @Mapping(target = "pagination", source = "pagination")
    RetrieveDocumentRequestMessage toCommandMessage(DocumentFilterAndPaginationRequest documentFilterAndPaginationRequest);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "response", source = "response")
    @Mapping(target = "documentId", source = "documentId")
    DownloadDocumentRequestMessage toCommandMessage(HttpServletResponse response, int documentId);

    DocumentResponse toResponse(DocumentDomainEntity documentDomainEntity);
}
