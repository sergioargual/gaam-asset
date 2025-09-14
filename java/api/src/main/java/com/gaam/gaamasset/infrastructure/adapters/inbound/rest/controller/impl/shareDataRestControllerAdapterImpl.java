package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.application.ports.inbound.ShareTypeUseCaseServicePort;
import com.gaam.gaamasset.application.ports.inbound.ShareholderUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.ShareDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.ShareTypeResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholderResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesTypeResponse;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.ShareExchangeJpaRepository;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@RequestMapping("${api.endpoints.shareDataManagement.mapping}")
@AllArgsConstructor
@Validated
@Slf4j
public class ShareDataRestControllerAdapterImpl implements ShareDataRestControllerAdapter{

    private final ShareholderUseCaseServicePort shareholderUseCaseServicePort;

    private final ShareTypeUseCaseServicePort shareTypeUseCaseServicePort;

    /**
     * @return ResponseEntity<SharesByShareholdersResponse>
     * @throws Exception 
     */
    @Override 
    public ResponseEntity<SharesByShareholdersResponse> getSharesByShareholder() {


        List<ActiveShareholderEntity> activeShareholderList =
            shareholderUseCaseServicePort.getTotalSharesByShareholder();

        if(activeShareholderList != null){


            List<SharesByShareholderResponse> sharesByShareholdersResponse =
            activeShareholderList.stream().map(this::sharesByShareholderToResponse).collect(Collectors.toList());
        
            SharesByShareholdersResponse wrapper = 
                SharesByShareholdersResponse.builder()
                .sharesByShareholderResponseList(sharesByShareholdersResponse)
                .build();


            return ResponseEntity.ok(wrapper);
        }   

        return null;
        
    }



    @Override
    public ResponseEntity<SharesTypeResponse> getShareInfo() throws Exception {
        
        List<ShareInfoOnTheMarketEntity> shareInfoOnTheMarketEntities = 
            shareTypeUseCaseServicePort.getSharesInfo();

        if(shareInfoOnTheMarketEntities != null){

            List<ShareTypeResponse> sharesInfoResponse =
            shareInfoOnTheMarketEntities.stream().map(this::shareInfoToResponse).collect(Collectors.toList());

            SharesTypeResponse wrapper = 
                SharesTypeResponse.builder()
                .shareTypeResponses(sharesInfoResponse)
                .build();

            return ResponseEntity.ok(wrapper);

        }

        return null;

    }

    /** mapper */
    private ShareTypeResponse shareInfoToResponse(ShareInfoOnTheMarketEntity entity){
        return ShareTypeResponse.builder()
        .Name(entity.getName())
        .voteRigth(entity.getVoteRigth())
        .marketTotalAmount(entity.getMarketTotalAmount())
        .build();
    }

    /** mapper */
    private SharesByShareholderResponse sharesByShareholderToResponse(ActiveShareholderEntity entity){
        return SharesByShareholderResponse.builder()
        //.shareholderId(entity.getShareholder().getShareholderId())
        .firstName(entity.getName())
        .isLegalEntity(entity.getIsEntityLegal())
        .totalAmount(entity.getTotalSharesAmount())
        .build();
    }

}
