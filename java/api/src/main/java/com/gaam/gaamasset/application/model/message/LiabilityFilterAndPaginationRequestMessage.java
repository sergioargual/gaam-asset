package com.gaam.gaamasset.application.model.message;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.LiabilityFilterRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.PaginationRequest;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LiabilityFilterAndPaginationRequestMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

    private String id;
    
    private LiabilityFilterRequest filters;
    private PaginationRequest pagination;
}
