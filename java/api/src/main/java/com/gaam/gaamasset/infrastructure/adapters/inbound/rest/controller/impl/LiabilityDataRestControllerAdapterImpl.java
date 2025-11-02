package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.io.Serializable;
import java.util.List;
import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.application.model.command.LiabilityFilterAndPaginationCommand;
import com.gaam.gaamasset.application.model.event.LiabilityFilterAndPaginationEvent;
import com.gaam.gaamasset.application.model.message.LiabilityFilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.LiabilityUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.LiabilityDomainEntity;
import com.gaam.gaamasset.domain.entity.UuidProvider;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.LiabilityDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.AssetsMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.FilterAndPaginationMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.LiabilityFilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.LiabilitiesResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.platform.ResponseEntityBuilder;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@RequestMapping("${api.endpoints.liabilityDataManagement.mapping}")
@AllArgsConstructor
@Validated
@Slf4j
public class LiabilityDataRestControllerAdapterImpl implements LiabilityDataRestControllerAdapter{

    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final UuidProvider uuidProvider;
    private final AssetsMapper assetsMapper;
    private final FilterAndPaginationMapper filterAndPaginationMapper;
    private final LiabilityUseCaseServicePort liabilityUseCaseServicePort;
    private final ResponseEntityBuilder<LiabilitiesResponse, String> liabilitesResponseEntityBuilder;

    @Override
    public ResponseEntity<LiabilitiesResponse> getLiabilities(
            @Valid @NotNull LiabilityFilterAndPaginationRequest filterAndPaginationRequest) throws Exception {
        
        log.info("[START] LiabilityDataRestControllerAdapterImpl.getLiabilities");

        LiabilityFilterAndPaginationCommand command = 
            new CommandBuilderImpl<LiabilityFilterAndPaginationCommand, LiabilityFilterAndPaginationRequestMessage>()
                .fromClass(LiabilityFilterAndPaginationCommand.class)
                .withMessage(filterAndPaginationMapper.filterAndPaginationRequestToCommandMessage(filterAndPaginationRequest))
                .withId(uuidProvider.generateUuid())
                .build();
        
        LiabilityFilterAndPaginationEvent domainEvent = liabilityUseCaseServicePort.handle(command);

        List<LiabilityDomainEntity> liabilityResponse =
            domainEvent.getMessage().getLiabilities();

        PaginationResponse paginationResponse =
            domainEvent.getMessage().getPagination();

        LiabilitiesResponse responseBody = 
            LiabilitiesResponse.builder()
            .id(domainEvent.getId().toString())
            .liabilitiesResponses(liabilityResponse)
            .pagination(paginationResponse)
            .build();

        ResponseEntity<LiabilitiesResponse> response = liabilitesResponseEntityBuilder.buildPostMappingResponse(responseBody);

        log.info("[END] LiabilityDataRestControllerAdapterImpl.getLiabilities - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
        
    }

}
