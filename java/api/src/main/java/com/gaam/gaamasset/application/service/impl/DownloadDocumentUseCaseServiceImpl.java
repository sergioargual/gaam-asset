package com.gaam.gaamasset.application.service.impl;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.mapper.AppDocumentMapper;
import com.gaam.gaamasset.application.model.command.DownloadDocumentCommand;
import com.gaam.gaamasset.application.model.event.DownloadDocumentEvent;
import com.gaam.gaamasset.application.model.event.UploadDocumentEvent;
import com.gaam.gaamasset.application.model.message.DownloadDocumentMessage;
import com.gaam.gaamasset.application.model.message.DownloadDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.LiabilityFilterAndPaginationMessage;
import com.gaam.gaamasset.application.model.message.LiabilityFilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.model.message.UploadDocumentMessage;
import com.gaam.gaamasset.application.ports.inbound.DownloadDocumentUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.BucketRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.DocumentRepositoryPort;
import com.gaam.gaamasset.domain.entity.DocumentDomainEntity;
import com.gaam.gaamasset.domain.entity.LiabilityDomainEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.specification.DocumentSpecifications;
import com.gaam.gaamasset.infrastructure.adapters.inbound.specification.LiabilitySpecifications;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Liability;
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
    public DownloadDocumentEvent handle(@Valid @NotNull DownloadDocumentCommand command) throws Exception {
        
        log.info("[START] - DownloadDocumentUseCaseServiceImpl.handle - "
            + "Command Id: {} - Message Request ID: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage().getId())
        );


        DownloadDocumentMessage eventMessage = downloadDocuments(command.getMessage());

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

    private DownloadDocumentMessage downloadDocuments(DownloadDocumentRequestMessage requestMessage) {
        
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

        return DownloadDocumentMessage.builder()
                .documents(documentEntities)
                .pagination(paginationResponse)
                .build();

    }
    
}
