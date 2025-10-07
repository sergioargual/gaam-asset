package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.io.Serializable;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.application.model.command.GenerateTotalSharesCommand;
import com.gaam.gaamasset.application.model.event.GetSharesByShareholderEvent;
import com.gaam.gaamasset.application.model.message.GenerateSharesByShareholderRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.ShareTypeUseCaseServicePort;
import com.gaam.gaamasset.application.ports.inbound.ShareholderUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;
import com.gaam.gaamasset.domain.entity.UuidProvider;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.ShareDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.SharesMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.ShareTypeResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholderResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesTypeResponse;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBuilder;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.platform.ResponseEntityBuilder;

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
    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final SharesMapper sharesMapper;
    private final UuidProvider uuidProvider;
    private final ResponseEntityBuilder<SharesByShareholdersResponse, String> responseEntityBuilder;

    /**
     * @return ResponseEntity<SharesByShareholdersResponse>
     * @throws Exception 
     */
    @Override 
    public ResponseEntity<SharesByShareholdersResponse> getSharesByShareholder() {

        log.info("[START] ShareDataRestControllerAdapterImpl.getSharesByShareholder");

        GenerateTotalSharesCommand command = 
            new CommandBuilderImpl<GenerateTotalSharesCommand, GenerateSharesByShareholderRequestMessage>()
                .fromClass(GenerateTotalSharesCommand.class)
                .withMessage(sharesMapper.toCommandMessage("null"))
                .withId(uuidProvider.generateUuid())
                .build();
        
        GetSharesByShareholderEvent domainEvent = shareholderUseCaseServicePort.handle(command);

        List<SharesByShareholderResponse> sharesByShareholdersResponse =
            domainEvent.getMessage().getActiveShareholderList().stream().map(sharesMapper::entityToResponse).collect(Collectors.toList());

        SharesByShareholdersResponse responseBody = 
            SharesByShareholdersResponse.builder()
            .id(domainEvent.getId().toString())
            .sharesByShareholderResponseList(sharesByShareholdersResponse)
            .build();

        ResponseEntity<SharesByShareholdersResponse> response = responseEntityBuilder.buildGetMappingResponse(responseBody);


        log.info("[END] ShareDataRestControllerAdapterImpl.getSharesByShareholder - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
             
    }



    @Override
    public ResponseEntity<SharesTypeResponse> getShareInfo() throws Exception {
        
        log.info("[INFO] Starting execution");

        List<ShareInfoOnTheMarketEntity> shareInfoOnTheMarketEntities = 
            shareTypeUseCaseServicePort.getSharesInfo();

        if(shareInfoOnTheMarketEntities != null){

            log.info("[INFO] Share Info List Size: {}", shareInfoOnTheMarketEntities.size());

            List<ShareTypeResponse> sharesInfoResponse =
            shareInfoOnTheMarketEntities.stream().map(this::shareInfoToResponse).collect(Collectors.toList());

            SharesTypeResponse wrapper = 
                SharesTypeResponse.builder()
                .shareTypeResponses(sharesInfoResponse)
                .build();

            log.info("[INFO] Finishing execution"); 
            return ResponseEntity.ok(wrapper);

        }

        log.warn("[WARN] No data found. Share Info List is {}", shareInfoOnTheMarketEntities);
        log.info("[INFO] Finishing execution"); 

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

}
