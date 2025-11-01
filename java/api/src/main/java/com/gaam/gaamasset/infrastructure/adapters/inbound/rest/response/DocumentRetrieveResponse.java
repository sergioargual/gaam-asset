package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.util.List;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "List of documents response")
public class DocumentRetrieveResponse implements Dto<String> {
    
    private static final long serialVersionUID = 134235236234634L;

    private String id;

    @Schema(description = "List of document response")
    private List<DocumentResponse> documentResponses;

    @Schema(description = "Page, Number of rows and size of document response")
    private PaginationResponse pagination;
}
