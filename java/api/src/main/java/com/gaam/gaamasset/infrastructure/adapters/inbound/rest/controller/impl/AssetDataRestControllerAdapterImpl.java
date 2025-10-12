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
import com.gaam.gaamasset.application.model.command.GenerateFixAssetsCommand;
import com.gaam.gaamasset.application.model.command.GenerateVariableAssetsCommand;
import com.gaam.gaamasset.application.model.command.GetAssetCommand;
import com.gaam.gaamasset.application.model.event.CreateAssetEvent;
import com.gaam.gaamasset.application.model.event.DeleteAssetEvent;
import com.gaam.gaamasset.application.model.event.FilterAndPaginationEvent;
import com.gaam.gaamasset.application.model.event.GetAssetEvent;
import com.gaam.gaamasset.application.model.event.GetFixAssetsEvent;
import com.gaam.gaamasset.application.model.event.GetVariableAssetsEvent;
import com.gaam.gaamasset.application.model.message.AssetRequestMessage;
import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.FilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsRequestMessage;
import com.gaam.gaamasset.application.ports.inbound.AssetUseCaseServicePort;
import com.gaam.gaamasset.domain.entity.UuidProvider;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.AssetDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.AssetsMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper.FilterAndPaginationMapper;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.CreateAssetRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.FilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DeleteAssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.FixAssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.FixAssetsResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.VariableAssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.VariableAssetsResponse;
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
    private final ResponseEntityBuilder<FixAssetsResponse, String> fixAssetsResponseEntityBuilder;
    private final ResponseEntityBuilder<VariableAssetsResponse, String> variableAssetsResponseEntityBuilder;
    private final ResponseEntityBuilder<DeleteAssetResponse, String> deleteAssetResponseEntityBuilder;
    private final ResponseEntityBuilder<AssetResponse, String> getAssetResponseEntityBuilder;

    /**
     * @return ResponseEntity<FixAssetsResponse>
     */
    @Override
    public ResponseEntity<FixAssetsResponse> getFixAssets() {
        
        log.info("[START] AssetDataRestControllerAdapterImpl.getFixAssets");

        GenerateFixAssetsCommand command = 
            new CommandBuilderImpl<GenerateFixAssetsCommand, GenerateFixAssetsRequestMessage>()
                .fromClass(GenerateFixAssetsCommand.class)
                .withMessage(assetsMapper.fixAssetsRequestToCommandMessage("null"))
                .withId(uuidProvider.generateUuid())
                .build();
        
        GetFixAssetsEvent domainEvent = assetUseCaseServicePort.handle(command);

        List<FixAssetResponse> fixAssetsResponse =
            domainEvent.getMessage().getFixAssetEntities().stream().map(assetsMapper::fixAssetsRequestToResponse).collect(Collectors.toList());

        FixAssetsResponse responseBody = 
            FixAssetsResponse.builder()
            .id(domainEvent.getId().toString())
            .fixAssetResponses(fixAssetsResponse)
            .build();

        ResponseEntity<FixAssetsResponse> response = fixAssetsResponseEntityBuilder.buildGetMappingResponse(responseBody);


        log.info("[END] AssetDataRestControllerAdapterImpl.getFixAssets - Response: {}",
        jacksonSerializer.getObjectAsString(response.getBody())); 

        return response;
    }

    /**
     * @return ResponseEntity<VariableAssetsResponse>
     */
    @Override
    public ResponseEntity<VariableAssetsResponse> getVariableAssets(@Valid
        @NotNull final FilterAndPaginationRequest filterAndPaginationRequest) {
        
        log.info("[START] AssetDataRestControllerAdapterImpl.getVariableAssets");

        FilterAndPaginationCommand command = 
            new CommandBuilderImpl<FilterAndPaginationCommand, FilterAndPaginationRequestMessage>()
                .fromClass(FilterAndPaginationCommand.class)
                .withMessage(filterAndPaginationMapper.filterAndPaginationRequestToCommandMessage(filterAndPaginationRequest))
                .withId(uuidProvider.generateUuid())
                .build();
        
        FilterAndPaginationEvent domainEvent = assetUseCaseServicePort.handle(command);

        List<VariableAssetResponse> variableAssetResponse =
            domainEvent.getMessage().getAssets().stream().map(assetsMapper::variableAssetsRequestToResponse).collect(Collectors.toList());

        PaginationResponse paginationResponse =
            domainEvent.getMessage().getPagination();

        VariableAssetsResponse responseBody = 
            VariableAssetsResponse.builder()
            .id(domainEvent.getId().toString())
            .variableAssetResponses(variableAssetResponse)
            .pagination(paginationResponse)
            .build();

        ResponseEntity<VariableAssetsResponse> response = variableAssetsResponseEntityBuilder.buildGetMappingResponse(responseBody);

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
