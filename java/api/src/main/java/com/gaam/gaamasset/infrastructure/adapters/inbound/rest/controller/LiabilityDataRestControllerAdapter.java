package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.FilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.LiabilityFilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.LiabilitiesResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.VariableAssetsResponse;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;

@Tag(name = "Liability Data API")
@Validated
public interface LiabilityDataRestControllerAdapter {
  
    @Operation(
        description = "Endpoint for liability info retrieval",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = LiabilitiesResponse.class))
            )

        }
    )
    @PostMapping(
        path = "/liability",
        consumes = MediaType.APPLICATION_JSON_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<LiabilitiesResponse> getLiabilities(
        @Parameter(
            description = "Filters and Pagination request", 
            required = true,
            schema = @Schema(implementation = LiabilityFilterAndPaginationRequest.class)
        )
        @RequestBody
        @Valid
        @NotNull final LiabilityFilterAndPaginationRequest filterAndPaginationRequest) throws Exception;
}
