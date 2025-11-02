package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.FilterAndPaginationRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateFixAssetsRequestMessage;
import com.gaam.gaamasset.application.model.message.LiabilityFilterAndPaginationRequestMessage;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.FilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.LiabilityFilterAndPaginationRequest;

@Mapper(componentModel = "spring")
public interface FilterAndPaginationMapper {

    @Mapping(target = "filters.description", source = "filterAndPaginationRequest.filters.description")
    @Mapping(target = "filters.assetTypeCod", source = "filterAndPaginationRequest.filters.assetTypeCod")
    @Mapping(target = "pagination.currentPage", source = "filterAndPaginationRequest.pagination.currentPage")
    @Mapping(target = "pagination.totalPages", source = "filterAndPaginationRequest.pagination.totalPages")
    @Mapping(target = "pagination.totalRows", source = "filterAndPaginationRequest.pagination.totalRows")
    @Mapping(target = "pagination.pageSize", source = "filterAndPaginationRequest.pagination.pageSize")
    FilterAndPaginationRequestMessage filterAndPaginationRequestToCommandMessage(FilterAndPaginationRequest filterAndPaginationRequest);

    @Mapping(target = "filters.description", source = "filterAndPaginationRequest.filters.description")
    @Mapping(target = "filters.liabilityTypeCod", source = "filterAndPaginationRequest.filters.liabilityTypeCod")
    @Mapping(target = "pagination.currentPage", source = "filterAndPaginationRequest.pagination.currentPage")
    @Mapping(target = "pagination.totalPages", source = "filterAndPaginationRequest.pagination.totalPages")
    @Mapping(target = "pagination.totalRows", source = "filterAndPaginationRequest.pagination.totalRows")
    @Mapping(target = "pagination.pageSize", source = "filterAndPaginationRequest.pagination.pageSize")
    LiabilityFilterAndPaginationRequestMessage filterAndPaginationRequestToCommandMessage(LiabilityFilterAndPaginationRequest filterAndPaginationRequest);
}
