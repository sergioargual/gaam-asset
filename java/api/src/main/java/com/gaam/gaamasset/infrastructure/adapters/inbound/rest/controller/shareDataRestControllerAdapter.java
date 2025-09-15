package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesTypeResponse;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;

/**
 * REST controller interface for company shares info retrieval.
 * 
 */
@Tag(name = "Share Company Data API")
@Validated
public interface ShareDataRestControllerAdapter {

    @Operation(
        description = "Endpoint for shareholder properties info retrieval",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = SharesByShareholdersResponse.class))
            )

        }
    )
    @GetMapping(
        path = "/shareholder",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<SharesByShareholdersResponse> getSharesByShareholder() throws Exception;

    @Operation(
        description = "Endpoint for all share info related to the company",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = SharesTypeResponse.class))
            )

        }
    )
    @GetMapping(
        path = "/share-type",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<SharesTypeResponse> getShareInfo() throws Exception;
    
}
