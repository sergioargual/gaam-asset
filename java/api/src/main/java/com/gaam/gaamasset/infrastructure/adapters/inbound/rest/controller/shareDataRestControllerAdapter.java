package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.RequestBody;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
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
public interface shareDataRestControllerAdapter {

    @Operation(
        description = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "",
                content = @Content(schema = @Schema(implementation = String.class))
            )

        }
    )
    ResponseEntity<String> getShareValue(
        @Parameter(
            description = "",
            required = true,
            schema = @Schema(implementation = String.class)
        )
        @RequestBody
        @Valid
        @NotNull
        final String string
    );
    
}
