package com.gaam.gaamasset.application.model.message;

import javax.validation.constraints.NotNull;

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
public class CreateAssetRequestMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

    private String id;

    private String name;

    private String description;

    private String sector;

	private String isin;

	private String ticker;

	private String urlWeb;

	private String shares;

	private String marketExchange;

    private String assetTypeCod;
}
