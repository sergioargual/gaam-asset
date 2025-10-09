package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.FixAssetsResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.VariableAssetsResponse;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;

@Tag(name = "Asset Data API")
@Validated
public interface AssetDataRestControllerAdapter {
    
    @Operation(
        description = "Endpoint for fixed-asset info retrieval",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = FixAssetsResponse.class))
            )

        }
    )
    @GetMapping(
        path = "/fixed-asset",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<FixAssetsResponse> getFixAssets() throws Exception;


    @Operation(
        description = "Endpoint for variable-asset info retrieval",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = VariableAssetsResponse.class))
            )

        }
    )
    @GetMapping(
        path = "/variable-asset",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<VariableAssetsResponse> getVariableAssets() throws Exception;

}
