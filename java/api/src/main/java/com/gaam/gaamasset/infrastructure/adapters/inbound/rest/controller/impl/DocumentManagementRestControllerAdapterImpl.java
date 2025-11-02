package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.io.Serializable;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletResponse;
import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.application.model.command.DownloadDocumentCommand;
import com.gaam.gaamasset.application.model.command.RetrieveDocumentCommand;
import com.gaam.gaamasset.application.model.command.UploadDocumentCommand;
import com.gaam.gaamasset.application.model.event.DownloadDocumentEvent;
import com.gaam.gaamasset.application.model.event.RetrieveDocumentEvent;
import com.gaam.gaamasset.application.model.event.UploadDocumentEvent;
import com.gaam.gaamasset.application.model.message.DownloadDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.RetrieveDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.UploadDocumentRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.DownloadDocumentUseCaseServicePort;
import com.gaam.gaamasset.application.ports.inbound.UploadDocumentUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.DocumentDomainEntity;
import com.gaam.gaamasset.domain.entity.UuidProvider;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.DocumentManagementRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.DocumentMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.DocumentFilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentDownloadResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentRetrieveResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentUploadResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.platform.ResponseEntityBuilder;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@RequestMapping("${api.endpoints.documentDataManagement.mapping}")
@AllArgsConstructor
@Validated
@Slf4j
public class DocumentManagementRestControllerAdapterImpl 
    implements DocumentManagementRestControllerAdapter {
        
    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final UuidProvider uuidProvider;
    private final DocumentMapper documentMapper;
    private final UploadDocumentUseCaseServicePort uploadDocumentUseCaseServicePort;
    private final DownloadDocumentUseCaseServicePort downloadDocumentUseCaseServicePort;
    private final ResponseEntityBuilder<DocumentUploadResponse, String> uploadDocumentResponseEntityBuilder;
    private final ResponseEntityBuilder<DocumentRetrieveResponse, String> retrieveDocumentResponseEntityBuilder;
    private final ResponseEntityBuilder<DocumentDownloadResponse, String> downloadDocumentResponseEntityBuilder;

    @Override
    public ResponseEntity<DocumentUploadResponse> uploadDocument(
        @Valid @NotNull MultipartFile inputfileRequest) throws Exception {

        log.info("[START] DocumentManagementRestControllerAdapterImpl.uploadDocument");

        UploadDocumentCommand command = 
            new CommandBuilderImpl<UploadDocumentCommand, UploadDocumentRequestMessage>()
                .fromClass(UploadDocumentCommand.class)
                .withMessage(documentMapper.toCommandMessage(inputfileRequest))
                .withId(uuidProvider.generateUuid())
                .build();

        UploadDocumentEvent domainEvent = uploadDocumentUseCaseServicePort.handle(command);

        DocumentUploadResponse responseBody = 
            DocumentUploadResponse.builder()
            .id(domainEvent.getId().toString())
            .build();

        ResponseEntity<DocumentUploadResponse> response = uploadDocumentResponseEntityBuilder.buildPostMappingResponse(responseBody);

        log.info("[END] DocumentManagementRestControllerAdapterImpl.uploadDocument - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    }

    @Override
    public ResponseEntity<DocumentRetrieveResponse> retrieveDocument(
        @Valid @NotNull DocumentFilterAndPaginationRequest documentFilterAndPaginationRequest) throws Exception {

        log.info("[START] DocumentManagementRestControllerAdapterImpl.retrieveDocument");

        RetrieveDocumentCommand command = 
            new CommandBuilderImpl<RetrieveDocumentCommand, RetrieveDocumentRequestMessage>()
                .fromClass(RetrieveDocumentCommand.class)
                .withMessage(documentMapper.toCommandMessage(documentFilterAndPaginationRequest))
                .withId(uuidProvider.generateUuid())
                .build();

        RetrieveDocumentEvent domainEvent = downloadDocumentUseCaseServicePort.handle(command);

        List<DocumentDomainEntity> documentDomainEntities =
            domainEvent.getMessage().getDocuments();

        PaginationResponse paginationResponse =
            domainEvent.getMessage().getPagination();

        DocumentRetrieveResponse responseBody = 
            DocumentRetrieveResponse.builder()
            .id(domainEvent.getId().toString())
            .documentResponses(documentDomainEntities.stream().map(documentMapper::toResponse).collect(Collectors.toList()))
            .pagination(paginationResponse)
            .build();

        ResponseEntity<DocumentRetrieveResponse> response = retrieveDocumentResponseEntityBuilder.buildPostMappingResponse(responseBody);

        log.info("[END] DocumentManagementRestControllerAdapterImpl.retrieveDocument - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody()));
        return response;
    }

    @Override
    public ResponseEntity<DocumentDownloadResponse> downloadDocument(HttpServletResponse servletResponse, @Valid @NotNull int documentId)
            throws Exception {
        
        log.info("[START] DocumentManagementRestControllerAdapterImpl.downloadDocument");

        DownloadDocumentCommand command =
            new CommandBuilderImpl<DownloadDocumentCommand, DownloadDocumentRequestMessage>()
                .fromClass(DownloadDocumentCommand.class)
                .withMessage(documentMapper.toCommandMessage(servletResponse, documentId))
                .withId(uuidProvider.generateUuid())
                .build();

        DownloadDocumentEvent domainEvent = downloadDocumentUseCaseServicePort.handle(command);

        DocumentDownloadResponse responseBody = 
            DocumentDownloadResponse.builder()
            .id(domainEvent.getId().toString())
            .build();

        ResponseEntity<DocumentDownloadResponse> response = downloadDocumentResponseEntityBuilder.buildGetMappingResponse(responseBody);

        log.info("[END] DocumentManagementRestControllerAdapterImpl.downloadDocument - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody()));
        return response;
    }
    
}
