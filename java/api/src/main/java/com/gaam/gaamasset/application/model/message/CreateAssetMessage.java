package com.gaam.gaamasset.application.model.message;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateAssetMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

    private String id;
    
    private String assetId;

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
