package com.gaam.gaamasset.application.service.impl;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.mapper.GenerateAssetsMapper;
import com.gaam.gaamasset.application.mapper.GenerateSharesMapper;
import com.gaam.gaamasset.application.model.command.GenerateFixAssetsCommand;
import com.gaam.gaamasset.application.model.event.GetFixAssetsEvent;
import com.gaam.gaamasset.application.model.event.GetSharesByShareholderEvent;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderMessage;
import com.gaam.gaamasset.application.ports.inbound.AssetUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.ShareExchangeRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.ShareholderRepositoryPort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.FixAssetEntity;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;
import com.gaam.gaamasset.infrastructure.configuration.platform.UseCaseService;

@UseCaseService
@AllArgsConstructor
@Slf4j
@Validated
public class AssetUseCaseServiceImpl implements AssetUseCaseServicePort{

    private final ShareholderRepositoryPort shareholderRepositoryPort;
    private final ShareExchangeRepositoryPort shareExchangeRepositoryPort;
    private final GenerateAssetsMapper generateAssetsMapper;
    private final JacksonSerializer<Serializable> jacksonSerializer;

    public GetFixAssetsEvent handle(@Valid @NotNull final GenerateFixAssetsCommand command) {

        log.info("[START] - AssetUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        List<Integer> shareholderIdList = 
        shareholderRepositoryPort.findAllShareholdersId();

        log.info("[INFO] Shareholders Id: {}", shareholderIdList);
        

        List<FixAssetEntity> fixAssetEntities = 
            getFixAssetEntities(shareholderIdList);
        

        log.info("[INFO] Active Shareholder List Size: {}", fixAssetEntities.size());

        GenerateFixAssetsMessage eventMessage = 
            generateAssetsMapper.fixAssetRequestToEventMessage(command.getMessage(), fixAssetEntities);

        GetFixAssetsEvent domainEvent = 
            new DomainEventBuilderImpl<GetFixAssetsEvent, GenerateFixAssetsMessage>()
                .fromClass(GetFixAssetsEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - AssetUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
    }

    private List<FixAssetEntity> getFixAssetEntities(List<Integer> idList){
        
        List<FixAssetEntity> fixAssetEntities = 
            new ArrayList<>();

        idList.stream().forEach(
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

                    fixAssetEntities.add(FixAssetEntity.builder()
                        .name("shareholderEntityById.getName()")
                        .description("shareholderEntityById.getDescription()")
                        .isin("shareholderEntityById.getIsin()")
                        .ticker("shareholderEntityById.getTicker()")
                        .shares("String.valueOf(shareholderEntityById.getTotalSharesAmount())")
                        .build());

                } else {
                    log.warn("[WARN] Shareholder with id {} not found or has zero shares", id);
                }

            }
        );

        return fixAssetEntities;
    }
}
