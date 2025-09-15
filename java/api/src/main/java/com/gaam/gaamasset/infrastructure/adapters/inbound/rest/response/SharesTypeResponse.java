package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.util.List;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Request for total company shares info")
public class SharesTypeResponse {

    /** List of shares types available on the market. */
    @Schema(description = "List of shares types on the market")
    private List<ShareTypeResponse> shareTypeResponses;


}
