package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.util.List;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Schema(description = "Request for data recovery of the number of shares per shareholder")
public class SharesByShareholdersResponse implements Dto<String> {
    
    private static final long serialVersionUID = 134235236234634L;

    private String id;

    /** List of shares amount by shareholder. */
    @Schema(description = "List of shares amount by shareholder")
    private List<SharesByShareholderResponse> sharesByShareholderResponseList;


}
