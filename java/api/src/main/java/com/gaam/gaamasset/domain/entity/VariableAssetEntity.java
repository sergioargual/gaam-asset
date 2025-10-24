package com.gaam.gaamasset.domain.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
@AllArgsConstructor
public class VariableAssetEntity {

    private int assetId;
    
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
