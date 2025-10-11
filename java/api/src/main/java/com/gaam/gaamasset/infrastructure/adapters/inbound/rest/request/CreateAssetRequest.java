package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request;

import java.io.Serializable;

import javax.validation.constraints.NotNull;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Fixed asset response")
public class CreateAssetRequest implements Serializable{
    
    private static final long serialVersionUID = 134235236234634L;

    @NotNull
    @Schema(description = "name of the asset")
    private String name;

    @Schema(description = "description of the asset")
    private String description;

    @Schema(description = "sector of the asset")
    private String sector;

    @NotNull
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

    @NotNull
    @Schema(description = "asset type code")
    private String assetTypeCod;
}
