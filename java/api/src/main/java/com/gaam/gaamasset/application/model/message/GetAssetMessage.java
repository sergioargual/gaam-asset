package com.gaam.gaamasset.application.model.message;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GetAssetMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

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

    @Schema(description = "asset type")
    private String asset_type_cod;
}
