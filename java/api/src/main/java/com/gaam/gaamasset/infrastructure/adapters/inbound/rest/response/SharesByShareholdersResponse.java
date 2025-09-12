package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.util.List;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Request for data recovery of the number of shares per shareholder")
public class SharesByShareholdersResponse {
    
    /** List of shares amount by shareholder. */
    @Schema(description = "List of shares amount by shareholder")
    private List<SharesByShareholderResponse> sharesByShareholderResponseList;
}
