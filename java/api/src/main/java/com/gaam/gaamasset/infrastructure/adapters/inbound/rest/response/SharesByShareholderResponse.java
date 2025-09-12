package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.util.List;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Request for data recovery of the number of shares for a shareholder")
public class SharesByShareholderResponse {

    // @Schema(description = "shareholder ID")
    // private Integer shareholderId;

	@Schema(description = "shareholder first name")
    private String firstName;

	/*
	@Schema(description = "shareholder frist surname")
    private String surname1;

	@Schema(description = "shareholder second surname")
    private String surname2;
	*/

	@Schema(description = "total amount of shares own by shareholder")
	private Integer totalAmount;

	@Schema(description = "check to shows if the shareholder is a legal entity")
	private Boolean isLegalEntity;

}
