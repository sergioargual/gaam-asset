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
public class PaginationRequest implements Serializable{
    
    private static final long serialVersionUID = 134235236234634L;

    @Schema(defaultValue = "1")
    private int currentPage;
    private int totalPages; 
    private int totalRows; 

    @Schema(defaultValue = "50")
    private int pageSize;

}
