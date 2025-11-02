package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import java.math.BigInteger;
import java.sql.Timestamp;

import io.swagger.v3.oas.annotations.media.Schema;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Document response")
public class DocumentResponse {

    @Schema(description = "Document Id")
    private int documentId;

    @Schema(description = "File Name")
	private String fileName;

    @Schema(description = "Description")
	private String description;

    @Schema(description = "Bucket Id")
	private int bucketId;

    @Schema(description = "Mime Type")
	private String mimeType;

    @Schema(description = "Size Byte")
	private BigInteger sizeByte;

    @Schema(description = "Upload Date")
	private Timestamp uploadDate;
}
