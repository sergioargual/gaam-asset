package com.gaam.gaamasset.domain.entity;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
@AllArgsConstructor
public class FixAssetEntity {

	private int assetId;

    private String name;

    private String description;

	private String isin;

	private String ticker;
    
	private String shares;
}
