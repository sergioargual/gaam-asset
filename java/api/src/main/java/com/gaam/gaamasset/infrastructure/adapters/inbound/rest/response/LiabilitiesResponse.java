package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.util.List;

import com.gaam.gaamasset.domain.entity.LiabilityDomainEntity;
import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "List of liabilities response")
public class LiabilitiesResponse implements Dto<String> {
    
    private static final long serialVersionUID = 134235236234634L;

    private String id;

    /** List of shares types available on the market. */
    @Schema(description = "List of liabilities response")
    private List<LiabilityDomainEntity> liabilitiesResponses;

    /** Page, Number of rows and size of variable assets response. */
    @Schema(description = "Page, Number of rows and size of liabilities response")
    private PaginationResponse pagination;

}
