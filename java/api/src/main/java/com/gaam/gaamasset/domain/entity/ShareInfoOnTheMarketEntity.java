package com.gaam.gaamasset.domain.entity;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
@AllArgsConstructor
public class ShareInfoOnTheMarketEntity {

    private String name;
    private int voteRigth;
	private Integer marketTotalAmount;

}
