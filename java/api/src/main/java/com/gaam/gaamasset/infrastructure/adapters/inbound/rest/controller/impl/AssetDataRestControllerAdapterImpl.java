package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.io.Serializable;
import java.util.List;
import java.util.stream.Collectors;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.application.model.command.CreateAssetCommand;
import com.gaam.gaamasset.application.model.command.DeleteAssetCommand;
import com.gaam.gaamasset.application.model.command.FilterAndPaginationCommand;
import com.gaam.gaamasset.application.model.command.GetAssetCommand;
import com.gaam.gaamasset.application.model.event.CreateAssetEvent;
import com.gaam.gaamasset.application.model.event.DeleteAssetEvent;
import com.gaam.gaamasset.application.model.event.FilterAndPaginationEvent;
import com.gaam.gaamasset.application.model.event.GetAssetEvent;
import com.gaam.gaamasset.application.model.message.AssetRequestMessage;
import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.FilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.AssetUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.UuidProvider;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.AssetDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.AssetsMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.FilterAndPaginationMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.CreateAssetRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.FilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DeleteAssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetFromAssetsResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetsResponse;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.platform.ResponseEntityBuilder;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@RequestMapping("${api.endpoints.assetDataManagement.mapping}")
@AllArgsConstructor
@Validated
@Slf4j
public class AssetDataRestControllerAdapterImpl implements AssetDataRestControllerAdapter{

    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final UuidProvider uuidProvider;
    private final AssetsMapper assetsMapper;
    private final FilterAndPaginationMapper filterAndPaginationMapper;
    private final AssetUseCaseServicePort assetUseCaseServicePort;
    private final ResponseEntityBuilder<AssetsResponse, String> postAssetsResponseEntityBuilder;
    private final ResponseEntityBuilder<DeleteAssetResponse, String> deleteAssetResponseEntityBuilder;
    private final ResponseEntityBuilder<AssetResponse, String> getAssetResponseEntityBuilder;

    /**
     * @return ResponseEntity<VariableAssetsResponse>
     */
    @Override
    public ResponseEntity<AssetsResponse> getAssets(@Valid
        @NotNull final FilterAndPaginationRequest filterAndPaginationRequest) {
        
        log.info("[START] AssetDataRestControllerAdapterImpl.getVariableAssets");

        FilterAndPaginationCommand command = 
            new CommandBuilderImpl<FilterAndPaginationCommand, FilterAndPaginationRequestMessage>()
                .fromClass(FilterAndPaginationCommand.class)
                .withMessage(filterAndPaginationMapper.filterAndPaginationRequestToCommandMessage(filterAndPaginationRequest))
                .withId(uuidProvider.generateUuid())
                .build();
        
        FilterAndPaginationEvent domainEvent = assetUseCaseServicePort.handle(command);

        List<AssetFromAssetsResponse> assetResponses =
            domainEvent.getMessage().getAssets().stream().map(assetsMapper::assetsRequestToResponse).collect(Collectors.toList());

        PaginationResponse paginationResponse =
            domainEvent.getMessage().getPagination();

        AssetsResponse responseBody = 
            AssetsResponse.builder()
            .id(domainEvent.getId().toString())
            .assetResponses(assetResponses)
            .pagination(paginationResponse)
            .build();

        ResponseEntity<AssetsResponse> response = postAssetsResponseEntityBuilder.buildGetMappingResponse(responseBody);

        log.info("[END] AssetDataRestControllerAdapterImpl.getVariableAssets - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    }

    @Override
    public ResponseEntity<DeleteAssetResponse> deleteAsset(Integer assetId) throws Exception {
        log.info("[START] AssetDataRestControllerAdapterImpl.deleteAsset");

        DeleteAssetCommand command = 
            new CommandBuilderImpl<DeleteAssetCommand, DeleteAssetRequestMessage>()
                .fromClass(DeleteAssetCommand.class)
                .withMessage(assetsMapper.deleteAssetRequestToCommandMessage(assetId.toString()))
                .withId(uuidProvider.generateUuid())
                .build();
        
        DeleteAssetEvent domainEvent = assetUseCaseServicePort.handle(command);

        DeleteAssetResponse responseBody = 
            DeleteAssetResponse.builder()
            .id(domainEvent.getId().toString())
            .assetId(assetId)
            .status("DELETED")
            .build();

        ResponseEntity<DeleteAssetResponse> response = deleteAssetResponseEntityBuilder.buildDeleteMappingResponse(responseBody);


        log.info("[END] AssetDataRestControllerAdapterImpl.deleteAsset - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    }

    @Override
    public ResponseEntity<AssetResponse> getAsset(Integer assetId) throws Exception {
        log.info("[START] AssetDataRestControllerAdapterImpl.getAsset");

        GetAssetCommand command = 
            new CommandBuilderImpl<GetAssetCommand, AssetRequestMessage>()
                .fromClass(GetAssetCommand.class)
                .withMessage(assetsMapper.getAssetRequestToCommandMessage(assetId.toString()))
                .withId(uuidProvider.generateUuid())
                .build();
        
        GetAssetEvent domainEvent = assetUseCaseServicePort.handle(command);

        AssetResponse responseBody = 
            AssetResponse.builder()
            .id(domainEvent.getId().toString())
            .assetId(assetId)
            .assetTypeCod(domainEvent.getMessage().getAsset_type_cod())
            .description(domainEvent.getMessage().getDescription())
            .isin(domainEvent.getMessage().getIsin())
            .ticker(domainEvent.getMessage().getTicker())
            .marketExchange(domainEvent.getMessage().getMarketExchange())
            .name(domainEvent.getMessage().getName())
            .sector(domainEvent.getMessage().getSector())
            .urlWeb(domainEvent.getMessage().getUrlWeb())
            .shares(domainEvent.getMessage().getShares())
            .build();

        ResponseEntity<AssetResponse> response = getAssetResponseEntityBuilder.buildGetMappingResponse(responseBody);


        log.info("[END] AssetDataRestControllerAdapterImpl.getAsset - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    }

    @Override
    public ResponseEntity<AssetResponse> createAsset(@Valid @NotNull 
        CreateAssetRequest createAssetRequest) throws Exception {
        
        log.info("[START] AssetDataRestControllerAdapterImpl.createAsset - Request: {}",
        jacksonSerializer.getObjectAsString(createAssetRequest));

        CreateAssetCommand command = 
            new CommandBuilderImpl<CreateAssetCommand, CreateAssetRequestMessage>()
                .fromClass(CreateAssetCommand.class)
                .withMessage(assetsMapper.createAssetRequestToCommandMessage(createAssetRequest))
                .withId(uuidProvider.generateUuid())
                .build();
        
        CreateAssetEvent domainEvent = assetUseCaseServicePort.handle(command);

        AssetResponse responseBody = 
            AssetResponse.builder()
            .id(domainEvent.getId().toString())
            .build();

        ResponseEntity<AssetResponse> response = getAssetResponseEntityBuilder.buildGetMappingResponse(responseBody);


        log.info("[END] AssetDataRestControllerAdapterImpl.createAsset - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    }
    
}
