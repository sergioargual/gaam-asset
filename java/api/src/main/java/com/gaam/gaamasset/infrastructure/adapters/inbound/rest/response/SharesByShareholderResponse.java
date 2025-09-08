package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Request for data recovery of the number of shares for a shareholder")
public class SharesByShareholderResponse {

    @Schema(description = "")
    private String shareholderId;

    /*
     * {
			
			"shareholderId": 3,
			"firstName": "González Acosta Sociedad Patrimonial S.L.",
			"surname1": "",
			"surname2": "",
			"shareType": [
				{
					"shareTypeId": 0,
					"shareName": "tipo A",
					"voteRight": 1,
					"totalAmount": 280
				},
				{
					"shareTypeId": 1,
					"shareName": "tipo B",
					"voteRight": 2,
					"totalAmount": 490
				}
			]
			"isLegalEntity": true
			
		}
     */
}
