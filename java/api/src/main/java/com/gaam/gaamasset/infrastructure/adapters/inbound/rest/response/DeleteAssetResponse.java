package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Delete asset response")
public class DeleteAssetResponse implements Dto<String> {

    private static final long serialVersionUID = 134235236234634L;

    private String id;

    @Schema(description = "Id fix asset")
    private int assetId;
    
    @Schema(description = "petition asset status")
    private String status;
}
