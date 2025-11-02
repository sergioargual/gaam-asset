package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Fixed asset response")
public class FixAssetResponse {

    @Schema(description = "Id fix asset")
    private int assetId;
    
    @Schema(description = "name of the fix asset")
    private String name;

    @Schema(description = "description of the fix asset")
    private String description;

	@Schema(description = "ISIN of the fix asset")
	private String isin;

    @Schema(description = "ticker of the fix asset")
	private String ticker;

    @Schema(description = "number of shares owned in the fix asset")
	private String shares;
}
