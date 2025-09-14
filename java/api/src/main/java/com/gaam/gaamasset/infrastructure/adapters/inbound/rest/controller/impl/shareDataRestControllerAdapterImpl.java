package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.application.ports.inbound.ShareholderUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.ShareDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholderResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;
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
            activeShareholderList.stream().map(this::toResponse).collect(Collectors.toList());
        
            SharesByShareholdersResponse wrapper = 
                SharesByShareholdersResponse.builder()
                .sharesByShareholderResponseList(sharesByShareholdersResponse)
                .build();


            return ResponseEntity.ok(wrapper);
        }   

        return null;
        
    }

    /* mapper */
    private SharesByShareholderResponse toResponse(ActiveShareholderEntity entity){
        return SharesByShareholderResponse.builder()
        //.shareholderId(entity.getShareholder().getShareholderId())
        .firstName(entity.getName())
        .isLegalEntity(entity.getIsEntityLegal())
        .totalAmount(entity.getTotalSharesAmount())
        .build();
    }

    @Override
    public ResponseEntity<SharesByShareholdersResponse> getShareInfo() throws Exception {
        // TODO Auto-generated method stub
        throw new UnsupportedOperationException("Unimplemented method 'getSharesInfo'");
    }

}
