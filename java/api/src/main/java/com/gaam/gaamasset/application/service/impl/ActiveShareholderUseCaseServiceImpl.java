package com.gaam.gaamasset.application.service.impl;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collector;
import java.util.stream.Collectors;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.mapper.GenerateSharesMapper;
import com.gaam.gaamasset.application.model.command.GenerateTotalSharesCommand;
import com.gaam.gaamasset.application.model.event.GetSharesByShareholderEvent;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderMessage;
import com.gaam.gaamasset.application.ports.inbound.ShareholderUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.ShareExchangeRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.ShareholderRepositoryPort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;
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
public class ActiveShareholderUseCaseServiceImpl implements ShareholderUseCaseServicePort{

    private final ShareholderRepositoryPort shareholderRepositoryPort;
    private final ShareExchangeRepositoryPort shareExchangeRepositoryPort;
    private final GenerateSharesMapper generateSharesMapper;
    private final JacksonSerializer<Serializable> jacksonSerializer;

    @Override
    public GetSharesByShareholderEvent handle(@Valid @NotNull GenerateTotalSharesCommand command) {

        log.info("[START] - ActiveShareholderUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        List<Integer> shareholderIdList = 
        shareholderRepositoryPort.findAllShareholdersId();

        log.info("[INFO] Shareholders Id: {}", shareholderIdList);
        

        List<ActiveShareholderEntity> activeShareholderEntities = 
            getActiveShareHolderEntities(shareholderIdList);
        

        log.info("[INFO] Active Shareholder List Size: {}", activeShareholderEntities.size());

        GenerateSharesByShareholderMessage eventMessage = 
            generateSharesMapper.sharesByShareholderRequestToEventMessage(command.getMessage(), activeShareholderEntities);

        GetSharesByShareholderEvent domainEvent = 
            new DomainEventBuilderImpl<GetSharesByShareholderEvent, GenerateSharesByShareholderMessage>()
                .fromClass(GetSharesByShareholderEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - ActiveShareholderUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
    }

    private List<ActiveShareholderEntity> getActiveShareHolderEntities(List<Integer> shareholderIdList){
        
        List<ActiveShareholderEntity> activeShareholderEntities = 
            new ArrayList<>();

        shareholderIdList.stream().forEach(
            (id) -> {

                List<ShareExchange> shareExchangeList =
                shareExchangeRepositoryPort.findExchanges(id);

                int totalAmountById = 0;
                for (int i = 0; i < shareExchangeList.size(); i++) {
                    totalAmountById += shareExchangeList.get(i).getShareExchangeQuantity();
                }

                if(shareholderRepositoryPort.findById(id).isPresent()
                    && totalAmountById != 0){
                    Shareholder shareholder = shareholderRepositoryPort
                            .findById(id).get();
                        
                    ActiveShareholderEntity shareholderEntityById = 
                    ActiveShareholderEntity.builder()
                        .name(shareholder.getShareholderFirstName())
                        .totalSharesAmount(totalAmountById)
                        .isEntityLegal(shareholder.getLegalEntity())
                        .build();

                    activeShareholderEntities.add(shareholderEntityById);

                } else {
                    log.warn("[WARN] Shareholder with id {} not found or has zero shares", id);
                }

            }
        );

        return activeShareholderEntities;
    }
   
}
