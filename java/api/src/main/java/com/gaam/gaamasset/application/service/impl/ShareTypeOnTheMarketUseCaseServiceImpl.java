package com.gaam.gaamasset.application.service.impl;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.mapper.GenerateSharesMapper;
import com.gaam.gaamasset.application.model.command.GenerateShareInfoCommand;
import com.gaam.gaamasset.application.model.event.GetSharesByShareholderEvent;
import com.gaam.gaamasset.application.model.event.GetSharesInfoEvent;
import com.gaam.gaamasset.application.model.message.GenerateShareInfoMessage;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderMessage;
import com.gaam.gaamasset.application.ports.inbound.ShareTypeUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.ShareTypeRepositoryPort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareType;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@AllArgsConstructor
@Slf4j
@Validated
public class ShareTypeOnTheMarketUseCaseServiceImpl implements ShareTypeUseCaseServicePort{

    public final ShareTypeRepositoryPort shareTypeRepositoryPort;
    private final GenerateSharesMapper generateSharesMapper;
    private final JacksonSerializer<Serializable> jacksonSerializer;

    @Override
    public GetSharesInfoEvent handle(@Valid @NotNull final GenerateShareInfoCommand command) {
        
        log.info("[START] - ShareTypeOnTheMarketUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        List<ShareType> shareTypeList = 
            shareTypeRepositoryPort.findAllSharesType();

        List<ShareInfoOnTheMarketEntity> shareInfoEntities = 
            getShareInfoEntities(shareTypeList); 

        log.info("[INFO] Share Information List Size: {}", shareInfoEntities.size());

        GenerateShareInfoMessage eventMessage = 
            generateSharesMapper.shareInfoRequestToEventMessage(command.getMessage(), shareInfoEntities);

        GetSharesInfoEvent domainEvent = 
            new DomainEventBuilderImpl<GetSharesInfoEvent, GenerateShareInfoMessage>()
                .fromClass(GetSharesInfoEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - ShareTypeOnTheMarketUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
            

        
    }

    private List<ShareInfoOnTheMarketEntity> getShareInfoEntities(List<ShareType> shareTypeList){
        
        List<ShareInfoOnTheMarketEntity> shareInfoEntities = 
                new ArrayList<>();
        for(ShareType shareType : shareTypeList){

                log.info("[INFO] Processing Share Type: {}", shareType.getShareTypeName());

                ShareInfoOnTheMarketEntity shareInfoEntity =
                ShareInfoOnTheMarketEntity.builder()
                        .name(shareType.getShareTypeName())
                        .voteRigth(shareType.getVoteRight())
                        .marketTotalAmount(shareType.getTotalAmount())
                        .build();

                shareInfoEntities.add(shareInfoEntity);

                log.info("[INFO] Share Info Entity: {}", shareInfoEntity);
                
        }

        log.info("[INFO] Total Share Info Entities: {}", shareInfoEntities.size());
        return shareInfoEntities;
        
    }
    
}
