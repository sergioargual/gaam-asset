package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.io.Serializable;
import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.application.model.command.UploadDocumentCommand;
import com.gaam.gaamasset.application.model.event.UploadDocumentEvent;
import com.gaam.gaamasset.application.model.message.UploadDocumentRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.UploadDocumentUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.UuidProvider;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.DocumentManagementRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.DocumentMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentResponse;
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
    private final ResponseEntityBuilder<DocumentResponse, String> uploadDocumentResponseEntityBuilder;

    @Override
    public ResponseEntity<DocumentResponse> uploadDocument(
        @Valid @NotNull MultipartFile inputfileRequest) throws Exception {

        log.info("[START] DocumentManagementRestControllerAdapterImpl.uploadDocument");

        UploadDocumentCommand command = 
            new CommandBuilderImpl<UploadDocumentCommand, UploadDocumentRequestMessage>()
                .fromClass(UploadDocumentCommand.class)
                .withMessage(documentMapper.toCommandMessage(inputfileRequest))
                .withId(uuidProvider.generateUuid())
                .build();

        UploadDocumentEvent domainEvent = uploadDocumentUseCaseServicePort.handle(command);

        DocumentResponse responseBody = 
            DocumentResponse.builder()
            .id(domainEvent.getId().toString())
            .build();

        ResponseEntity<DocumentResponse> response = uploadDocumentResponseEntityBuilder.buildPostMappingResponse(responseBody);

        log.info("[END] DocumentManagementRestControllerAdapterImpl.uploadDocument - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    } 
    
}
