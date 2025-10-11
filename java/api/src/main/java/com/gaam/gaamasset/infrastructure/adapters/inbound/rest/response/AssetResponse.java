package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Fixed asset response")
public class AssetResponse implements Dto<String> {
    
    private static final long serialVersionUID = 134235236234634L;

    private String id;

    @Schema(description = "id of the asset")
    private int assetId;

    @Schema(description = "name of the asset")
    private String name;

    @Schema(description = "description of the asset")
    private String description;

    @Schema(description = "sector of the asset")
    private String sector;

	@Schema(description = "ISIN of the asset")
	private String isin;

    @Schema(description = "ticker of the asset")
	private String ticker;

    @Schema(description = "URL web of the asset")
	private String urlWeb;

    @Schema(description = "number of shares owned in the asset")
	private String shares;

    @Schema(description = "market exchange")
	private String marketExchange;

    @Schema(description = "asset type code")
    private String assetTypeCod;
}
