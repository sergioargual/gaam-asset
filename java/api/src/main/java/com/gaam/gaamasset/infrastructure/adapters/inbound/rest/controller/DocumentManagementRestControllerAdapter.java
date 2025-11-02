package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller;

import java.io.IOException;

import javax.servlet.http.HttpServletResponse;
import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.DocumentFilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.LiabilityFilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentDownloadResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentRetrieveResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DocumentUploadResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;

@Tag(name = "Document Data API")
@Validated
public interface DocumentManagementRestControllerAdapter {
    
    @Operation(
        description = "Endpoint to upload document",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = DocumentUploadResponse.class))
            )

        }
    )
    @PostMapping(
        path = "/upload",
        consumes = MediaType.MULTIPART_FORM_DATA_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<DocumentUploadResponse> uploadDocument(
        @Parameter(
            description = "Input file request", 
            required = true,
            schema = @Schema(implementation = MultipartFile.class)
        )
        @RequestParam("file")
        @Valid
        @NotNull final MultipartFile inputfile) throws Exception;


    @Operation(
        description = "Endpoint to upload document",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = DocumentUploadResponse.class))
            )

        }
    )
    @PostMapping(
        path = "/retrieve",
        consumes = MediaType.APPLICATION_JSON_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<DocumentRetrieveResponse> retrieveDocument(
        @Parameter(
            description = "Document filter and pagination request", 
            required = true,
            schema = @Schema(implementation = DocumentFilterAndPaginationRequest.class)
        )
        @RequestBody
        @Valid
        @NotNull final DocumentFilterAndPaginationRequest documentFilterAndPaginationRequest) throws Exception;


    @Operation(
        description = "Endpoint to download document",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = Void.class))
            )

        }
    )
    @GetMapping(
        path = "/download/{documentId}",
        produces = MediaType.MULTIPART_FORM_DATA_VALUE
    )
    ResponseEntity<DocumentDownloadResponse> downloadDocument(final HttpServletResponse response,
        @Parameter(
            description = "Document ID", 
            required = true,
            content = @Content(schema = @Schema(implementation = Integer.class))
        )
        @PathVariable
        @Valid
        @NotNull final int documentId) throws IOException, Exception;
}
