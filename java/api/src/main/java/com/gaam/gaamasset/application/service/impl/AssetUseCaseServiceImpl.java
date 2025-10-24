package com.gaam.gaamasset.application.service.impl;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.application.constant.AssetTypeEnum;
import com.gaam.gaamasset.application.mapper.AppAssetsMapper;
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
import com.gaam.gaamasset.application.model.message.CreateAssetMessage;
import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.DeleteAssetMessage;
import com.gaam.gaamasset.application.model.message.FilterAndPaginationMessage;
import com.gaam.gaamasset.application.model.message.FilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsMessage;
import com.gaam.gaamasset.application.model.message.GenerateVariableAssetsMessage;
import com.gaam.gaamasset.application.model.message.GetAssetMessage;
import com.gaam.gaamasset.application.ports.inbound.AssetUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.AssetRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.ShareExchangeRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.ShareholderRepositoryPort;
import com.gaam.gaamasset.domain.entity.AssetEntity;
import com.gaam.gaamasset.domain.entity.FixAssetEntity;
import com.gaam.gaamasset.domain.entity.VariableAssetEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.specification.AssetSpecifications;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;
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
    private final AssetRepositoryPort assetRepositoryPort;
    private final AppAssetsMapper appAssetsMapper;
    private final JacksonSerializer<Serializable> jacksonSerializer;

    public GetFixAssetsEvent handle(@Valid @NotNull final GenerateFixAssetsCommand command) {

        log.info("[START] - AssetUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        List<FixAssetEntity> fixAssetEntities = 
            getFixAssetEntities();
        
        GenerateFixAssetsMessage eventMessage = 
            appAssetsMapper.fixAssetRequestToEventMessage(command.getMessage(), fixAssetEntities);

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

    @Override
    public FilterAndPaginationEvent handle(@Valid @NotNull FilterAndPaginationCommand command) {
        
        log.info("[START] - AssetUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        FilterAndPaginationMessage eventMessage = 
            getVariableAssetEntities(command.getMessage());
        
        FilterAndPaginationEvent domainEvent = 
            new DomainEventBuilderImpl<FilterAndPaginationEvent, FilterAndPaginationMessage>()
                .fromClass(FilterAndPaginationEvent.class)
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

    @Override
    public DeleteAssetEvent handle(@Valid @NotNull DeleteAssetCommand command) {
        
        log.info("[START] - AssetUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        deleteAssetEntity(command.getMessage().getAssetId().toString());
        
        DeleteAssetMessage eventMessage = 
            appAssetsMapper.deleteAssetRequestToEventMessage(command.getMessage(), command.getMessage().getAssetId().toString());

        DeleteAssetEvent domainEvent = 
            new DomainEventBuilderImpl<DeleteAssetEvent, DeleteAssetMessage>()
                .fromClass(DeleteAssetEvent.class)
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

    @Override
    public GetAssetEvent handle(@Valid @NotNull GetAssetCommand command) {

        log.info("[START] - AssetUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        AssetEntity assetEntity =
        getAssetEntity(command.getMessage().getAssetId().toString());
        
        GetAssetMessage eventMessage = 
            appAssetsMapper.getAssetRequestToEventMessage(command.getMessage(), assetEntity);

        GetAssetEvent domainEvent = 
            new DomainEventBuilderImpl<GetAssetEvent, GetAssetMessage>()
                .fromClass(GetAssetEvent.class)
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

    @Override
    public CreateAssetEvent handle(@Valid @NotNull CreateAssetCommand command) {
        
        log.info("[START] - AssetUseCaseServiceImpl.handle - "
            + "Command Id: {} - Request: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage())
        );

        AssetEntity assetEntity =
        createAssetEntity(command.getMessage());
        
        CreateAssetMessage eventMessage = 
            appAssetsMapper.createAssetRequestToEventMessage(command.getMessage(), assetEntity);

        CreateAssetEvent domainEvent = 
            new DomainEventBuilderImpl<CreateAssetEvent, CreateAssetMessage>()
                .fromClass(CreateAssetEvent.class)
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

    private AssetEntity createAssetEntity(CreateAssetRequestMessage message) {
        
        Asset assetCreated = 
            assetRepositoryPort.createAsset(message);

        if (assetCreated == null) {
            return null;
        }


        return AssetEntity.builder()
            .assetId(assetCreated.getAssetId())
            .description(assetCreated.getDescription())
            .asset_type_cod(assetCreated.getAssetTypeCod())
            .isin(assetCreated.getIsin())
            .ticker(assetCreated.getTicker())
            .marketExchange(assetCreated.getMarketExchange())
            .name(assetCreated.getName())
            .sector(assetCreated.getSector())
            .shares(assetCreated.getTotalEquity().toString())
            .urlWeb(assetCreated.getUrlWeb())
            .build();
    }

    private AssetEntity getAssetEntity(String assetId) {
        
        Optional<Asset> optAsset = 
            assetRepositoryPort.getById(assetId);

        if (optAsset == null || !optAsset.isPresent()) {
            return null;
        }

        Asset asset = 
            optAsset.get();

        return AssetEntity.builder()
            .assetId(asset.getAssetId())
            .description(asset.getDescription())
            .asset_type_cod(asset.getAssetTypeCod())
            .isin(asset.getIsin())
            .ticker(asset.getTicker())
            .marketExchange(asset.getMarketExchange())
            .name(asset.getName())
            .sector(asset.getSector())
            .shares(asset.getTotalEquity().toString())
            .urlWeb(asset.getUrlWeb())
            .build();
    }

    private void deleteAssetEntity(String assetId) {
        
            assetRepositoryPort.deleteById(assetId);
    }

    private FilterAndPaginationMessage getVariableAssetEntities(FilterAndPaginationRequestMessage requestMessage){
        
        Pageable pageable = PageRequest.of(requestMessage.getPagination().getCurrentPage() - 1, requestMessage.getPagination().getPageSize(),
                Sort.by("name").ascending());
        Page<Asset> assetPage;

        Specification<Asset> spec = Specification.where(null);

        if (requestMessage.getFilters().getDescription() != null && !requestMessage.getFilters().getDescription().isEmpty()) {
            spec = spec.and(AssetSpecifications.descriptionOrNameContains(requestMessage.getFilters().getDescription()));
        }

        if (requestMessage.getFilters().getAssetTypeCod() != null && !requestMessage.getFilters().getAssetTypeCod().isEmpty()) {
            spec = spec.and(AssetSpecifications.assetTypeCod(requestMessage.getFilters().getAssetTypeCod()));
        }
        
        assetPage = assetRepositoryPort.findAll(spec, pageable);

        List<Asset> assets = assetPage.getContent();

        List<VariableAssetEntity> variableAssetEntities = 
            new ArrayList<>();

        for (Asset asset : assets) {

            variableAssetEntities.add(
                VariableAssetEntity.builder()
                    .assetId(asset.getAssetId())
                    .name(asset.getName())  
                    .description(asset.getDescription())
                    .sector(asset.getSector())
                    .isin(asset.getIsin())
                    .ticker(asset.getTicker())
                    .urlWeb(asset.getUrlWeb())
                    .marketExchange(asset.getMarketExchange())
                    .assetTypeCod(asset.getAssetTypeCod())
                    .build());
        }

        PaginationResponse paginationResponse =
            PaginationResponse.builder()
                .currentPage(assetPage.getNumber() + 1)
                .totalPages(assetPage.getTotalPages())
                .totalRows((int) assetPage.getTotalElements())
                .pageSize(assetPage.getSize())
                .build();

        return FilterAndPaginationMessage.builder()
                .assets(variableAssetEntities)
                .pagination(paginationResponse)
                .build();
    }

    private List<FixAssetEntity> getFixAssetEntities(){
        
        Optional<List<Asset>> optAssetList = 
            assetRepositoryPort.findAll();

        if (optAssetList.get().isEmpty()) {
            return null;
        }
                 
        List<Asset> assetList = 
            optAssetList.get();

        List<FixAssetEntity> fixAssetEntities = 
            new ArrayList<>();

        for (Asset asset : assetList) {

            if (AssetTypeEnum.FIX.getAssetTypeCod().equals(asset.getAssetTypeCod())) {
                fixAssetEntities.add(
                    FixAssetEntity.builder()
                    .assetId(asset.getAssetId())
                    .name(asset.getName())  
                    .description(asset.getDescription())
                    .isin(asset.getIsin())
                    .ticker(asset.getTicker())
                    .build());
            }

        }
            
        return fixAssetEntities;
    }

}
