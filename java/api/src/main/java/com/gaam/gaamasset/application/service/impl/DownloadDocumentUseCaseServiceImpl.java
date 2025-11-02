package com.gaam.gaamasset.application.service.impl;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.http.HttpHeaders;
import org.springframework.util.FileCopyUtils;
import org.springframework.util.StringUtils;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.mapper.AppDocumentMapper;
import com.gaam.gaamasset.application.model.command.DownloadDocumentCommand;
import com.gaam.gaamasset.application.model.command.RetrieveDocumentCommand;
import com.gaam.gaamasset.application.model.event.DownloadDocumentEvent;
import com.gaam.gaamasset.application.model.event.RetrieveDocumentEvent;
import com.gaam.gaamasset.application.model.message.RetrieveDocumentMessage;
import com.gaam.gaamasset.application.model.message.RetrieveDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.DownloadDocumentMessage;
import com.gaam.gaamasset.application.model.message.DownloadDocumentRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.DownloadDocumentUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.BucketRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.DocumentRepositoryPort;
import com.gaam.gaamasset.domain.entity.DocumentDomainEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.specification.DocumentSpecifications;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;
import com.gaam.gaamasset.infrastructure.configuration.platform.UseCaseService;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@UseCaseService
@AllArgsConstructor
@Slf4j
@Validated
public class DownloadDocumentUseCaseServiceImpl implements DownloadDocumentUseCaseServicePort{

    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final AppDocumentMapper appDocumentMapper;
    private final DocumentRepositoryPort documentRepositoryPort;
    private final BucketRepositoryPort bucketRepositoryPort;

    @Override
    public RetrieveDocumentEvent handle(@Valid @NotNull RetrieveDocumentCommand command) throws Exception {
        
        log.info("[START] - DownloadDocumentUseCaseServiceImpl.handle - "
            + "Command Id: {} - Message Request ID: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage().getId())
        );


        RetrieveDocumentMessage eventMessage = downloadDocuments(command.getMessage());

        RetrieveDocumentEvent domainEvent = 
            new DomainEventBuilderImpl<RetrieveDocumentEvent, RetrieveDocumentMessage>()
                .fromClass(RetrieveDocumentEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - DownloadDocumentUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
    }

    @Override
    public DownloadDocumentEvent handle(@Valid @NotNull DownloadDocumentCommand command) throws Exception {
        
        log.info("[START] - DownloadDocumentUseCaseServiceImpl.handle - "
            + "Command Id: {} - Message Request ID: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage().getId())
        );


        DownloadDocumentMessage eventMessage = findAndDownloadDocument(command.getMessage());

        DownloadDocumentEvent domainEvent = 
            new DomainEventBuilderImpl<DownloadDocumentEvent, DownloadDocumentMessage>()
                .fromClass(DownloadDocumentEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - DownloadDocumentUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
        
    }

    private DownloadDocumentMessage findAndDownloadDocument(DownloadDocumentRequestMessage message) throws Exception {

       Optional<Document> optDocumentEntity = documentRepositoryPort.findById(message.getDocumentId());

       if (!optDocumentEntity.isPresent()) {
        throw new Exception("[ERROR] DDBB - Document Not Found");
       }

        String fileName = StringUtils.cleanPath(optDocumentEntity.get().getName());
        String filePath = "C:/Files/SP/GaamAsset/bucket/files/" + optDocumentEntity.get().getBucket().getBucketPath();

        //headers
        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Type", optDocumentEntity.get().getMimeType());
        headers.add("Content-Disposition",String.format("inline; filename=\"" + fileName + "\""));

        File file = new File(filePath + fileName);
        if(file != null){
            message.getResponse().setHeader("Content-Type","multipart/form-data");
            message.getResponse().setHeader("Content-Disposition", String.format("inline; filename=\"" + fileName + "\""));
            InputStream inputStream = new FileInputStream(file);
            FileCopyUtils.copy(inputStream, message.getResponse().getOutputStream());
        }

       return DownloadDocumentMessage.builder()
            .build();
    }

    private RetrieveDocumentMessage downloadDocuments(RetrieveDocumentRequestMessage requestMessage) {
        
        Pageable pageable = PageRequest.of(requestMessage.getPagination().getCurrentPage() - 1, requestMessage.getPagination().getPageSize(),
                Sort.by("name").ascending());
        Page<Document> documentPage;

        Specification<Document> spec = Specification.where(null);

        if (requestMessage.getFilters().getDescription() != null && !requestMessage.getFilters().getDescription().isEmpty()) {
            spec = spec.and(DocumentSpecifications.descriptionOrNameContains(requestMessage.getFilters().getDescription()));
        }
     
        documentPage = documentRepositoryPort.findAll(spec, pageable);

        List<Document> documents = documentPage.getContent();

        List<DocumentDomainEntity> documentEntities = 
            new ArrayList<>();

        for (Document document : documents) {

            documentEntities.add(
                DocumentDomainEntity.builder()
                    .documentId(document.getDocumentId())
                    .fileName(document.getName())  
                    .description(document.getDescription())
                    .bucketId(document.getBucket().getBucketId())
                    .mimeType(document.getMimeType())
                    .sizeByte(document.getSizeByte())
                    .uploadDate(document.getUploadDate())
                    .build());
        }

        PaginationResponse paginationResponse =
            PaginationResponse.builder()
                .currentPage(documentPage.getNumber() + 1)
                .totalPages(documentPage.getTotalPages())
                .totalRows((int) documentPage.getTotalElements())
                .pageSize(documentPage.getSize())
                .build();

        return RetrieveDocumentMessage.builder()
                .documents(documentEntities)
                .pagination(paginationResponse)
                .build();

    }

    private String getFileExtension(String fileName) {
        int lastDotIndex = fileName.lastIndexOf('.');
        if (lastDotIndex > 0 && lastDotIndex < fileName.length() - 1) {
            return fileName.substring(lastDotIndex + 1);
        }
        return "";
    }
}
