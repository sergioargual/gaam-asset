package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request;

import java.io.Serializable;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Filter and Pagination request")
public class LiabilityFilterAndPaginationRequest implements Serializable{
    
    private static final long serialVersionUID = 134235236234634L;

    private LiabilityFilterRequest filters;
    
    private PaginationRequest pagination;
}
