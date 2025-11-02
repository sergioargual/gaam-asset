package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Request for company share info")
public class ShareTypeResponse {

    @Schema(description = "share type Name")
    private String name;

    @Schema(description = "number of vote rigths per share")
    private int voteRigth;

	@Schema(description = "total amount of shares on the market")
	private Integer marketTotalAmount;


}
