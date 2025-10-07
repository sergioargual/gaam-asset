package com.gaam.gaamasset.application.service.impl;

import java.util.ArrayList;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.ports.inbound.ShareTypeUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.ShareTypeRepositoryPort;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareType;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@AllArgsConstructor
@Slf4j
@Validated
public class ShareTypeOnTheMarketUseCaseServiceImpl implements ShareTypeUseCaseServicePort{

    public final ShareTypeRepositoryPort shareTypeRepositoryPort;

    @Override
    public List<ShareInfoOnTheMarketEntity> getSharesInfo() {
        
        List<ShareInfoOnTheMarketEntity> shareInfoEntities = 
            new ArrayList<>();

        for(ShareType shareType : shareTypeRepositoryPort.findAllSharesType()){

            log.info("[INFO] Processing Share Type: {}", shareType.getShareTypeName());

            ShareInfoOnTheMarketEntity shareInfoEntity =
            ShareInfoOnTheMarketEntity.builder()
                    .Name(shareType.getShareTypeName())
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
