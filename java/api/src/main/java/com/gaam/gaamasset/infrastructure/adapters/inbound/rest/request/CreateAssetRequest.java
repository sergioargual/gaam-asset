package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request;

import java.io.Serializable;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Pattern;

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
    @Pattern(
        regexp = "^[A-Z]{2}[A-Z0-9]{9}[0-9]$", 
        message = "El código ISIN debe tener el formato correcto: 2 letras + 9 alfanuméricos + 1 dígito"
    )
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
    @Pattern(
        regexp = "^[FV]$", 
        message = "El tipo de activo solo puede ser 'F' (Renta Fija) o 'V' (Renta Variable)"
    )
    @Schema(description = "asset type code")
    private String assetTypeCod;
}
