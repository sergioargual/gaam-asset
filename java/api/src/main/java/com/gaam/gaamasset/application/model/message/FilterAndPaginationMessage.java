package com.gaam.gaamasset.application.model.message;

import java.util.List;

import com.gaam.gaamasset.domain.entity.VariableAssetEntity;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.FilterRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.PaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.PaginationResponse;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FilterAndPaginationMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

    private String id;
    
    private List<VariableAssetEntity> assets;
    private PaginationResponse pagination;
    
}
