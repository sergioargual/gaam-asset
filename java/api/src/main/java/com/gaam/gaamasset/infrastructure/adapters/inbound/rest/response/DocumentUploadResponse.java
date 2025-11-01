package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Document response")
public class DocumentUploadResponse implements Dto<String> {
    
    private static final long serialVersionUID = 134235236234634L;

    private String id;

    private String cod;

    private String message;
}
