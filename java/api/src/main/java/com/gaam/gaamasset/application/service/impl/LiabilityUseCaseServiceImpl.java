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

import com.gaam.gaamasset.application.model.command.LiabilityFilterAndPaginationCommand;
import com.gaam.gaamasset.application.model.event.LiabilityFilterAndPaginationEvent;
import com.gaam.gaamasset.application.model.message.LiabilityFilterAndPaginationMessage;
import com.gaam.gaamasset.application.model.message.LiabilityFilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.LiabilityUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.LiabilityRepositoryPort;
import com.gaam.gaamasset.domain.entity.LiabilityDomainEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.specification.LiabilitySpecifications;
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
public class LiabilityUseCaseServiceImpl implements LiabilityUseCaseServicePort{
    
    
    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final LiabilityRepositoryPort liabilityRepositoryPort;

    @Override
    public LiabilityFilterAndPaginationEvent handle(
        @Valid @NotNull LiabilityFilterAndPaginationCommand command) {
        
        log.info("[START] - LiabilityUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        LiabilityFilterAndPaginationMessage eventMessage = 
            getLiabilityEntities(command.getMessage());
        
        LiabilityFilterAndPaginationEvent domainEvent = 
            new DomainEventBuilderImpl<LiabilityFilterAndPaginationEvent, LiabilityFilterAndPaginationMessage>()
                .fromClass(LiabilityFilterAndPaginationEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - LiabilityUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
    }

    private LiabilityFilterAndPaginationMessage getLiabilityEntities(LiabilityFilterAndPaginationRequestMessage requestMessage){
        
        Pageable pageable = PageRequest.of(requestMessage.getPagination().getCurrentPage() - 1, requestMessage.getPagination().getPageSize(),
                Sort.by("name").ascending());
        Page<Liability> liabilityPage;

        Specification<Liability> spec = Specification.where(null);

        if (requestMessage.getFilters().getDescription() != null && !requestMessage.getFilters().getDescription().isEmpty()) {
            spec = spec.and(LiabilitySpecifications.descriptionOrNameContains(requestMessage.getFilters().getDescription()));
        }

        if (requestMessage.getFilters().getLiabilityTypeCod() != null && !requestMessage.getFilters().getLiabilityTypeCod().isEmpty()) {
            spec = spec.and(LiabilitySpecifications.liabilityTypeCod(requestMessage.getFilters().getLiabilityTypeCod()));
        }
        
        liabilityPage = liabilityRepositoryPort.findAll(spec, pageable);

        List<Liability> liabilities = liabilityPage.getContent();

        List<LiabilityDomainEntity> liabilityEntities = 
            new ArrayList<>();

        for (Liability liability : liabilities) {

            liabilityEntities.add(
                LiabilityDomainEntity.builder()
                    .liabilityId(liability.getLiabilityId())
                    .name(liability.getName())  
                    .description(liability.getDescription())
                    .liabilityTypeCod(liability.getLiabilityTypeCod())
                    .executionDate(liability.getExecutionDate())
                    .quantity(liability.getQuantity())
                    .build());
        }

        PaginationResponse paginationResponse =
            PaginationResponse.builder()
                .currentPage(liabilityPage.getNumber() + 1)
                .totalPages(liabilityPage.getTotalPages())
                .totalRows((int) liabilityPage.getTotalElements())
                .pageSize(liabilityPage.getSize())
                .build();

        return LiabilityFilterAndPaginationMessage.builder()
                .liabilities(liabilityEntities)
                .pagination(paginationResponse)
                .build();
    }
    
}
