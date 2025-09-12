package com.gaam.gaamasset.application.service.impl;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collector;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.ports.inbound.ShareholderUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.ShareExchangeRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.ShareholderRepositoryPort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@AllArgsConstructor
@Slf4j
@Validated
public class ActiveShareholderUseCaseServiceImpl implements ShareholderUseCaseServicePort{

    public final ShareholderRepositoryPort shareholderRepositoryPort;

    public final ShareExchangeRepositoryPort shareExchangeRepositoryPort;

    @Override
    public List<ActiveShareholderEntity> getTotalSharesByShareholder() {
        
        List<Integer> shareholderIdList = 
        shareholderRepositoryPort.findAllShareholdersId();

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
                        .Name(shareholder.getShareholderFirstName())
                        .totalSharesAmount(totalAmountById)
                        .isEntityLegal(shareholder.getLegalEntity())
                        .build();

                    activeShareholderEntities.add(shareholderEntityById);

                }
   


            }
        );


        return activeShareholderEntities;
       
    }


    
}
