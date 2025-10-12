package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.CreateAssetRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request.FilterAndPaginationRequest;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.AssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.DeleteAssetResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.FixAssetsResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.VariableAssetsResponse;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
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
    @PostMapping(
        path = "/variable-asset",
        consumes = MediaType.APPLICATION_JSON_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<VariableAssetsResponse> getVariableAssets(
        @Parameter(
            description = "Filters and Pagination request", 
            required = true,
            schema = @Schema(implementation = FilterAndPaginationRequest.class)
        )
        @RequestBody
        @Valid
        @NotNull final FilterAndPaginationRequest filterAndPaginationRequest) throws Exception;

    @Operation(
        description = "Endpoint to delete asset",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: Eliminación exitosa",
                content = @Content(schema = @Schema(implementation = DeleteAssetResponse.class))
            ),

            @ApiResponse(
                responseCode = "202",
                description = "ACCEPTED: Eliminación aceptada pero no completada",
                content = @Content(schema = @Schema(implementation = DeleteAssetResponse.class))
            ),

            @ApiResponse(
                responseCode = "204",
                description = "NO CONTENT: Eliminación exitosa, sin cuerpo de respuesta",
                content = @Content(schema = @Schema(implementation = DeleteAssetResponse.class))
            ),

        }
    )
    @DeleteMapping(
        value = "/{assetId}",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<DeleteAssetResponse> deleteAsset(
        @Parameter(description = "asset id to be deleted", example = "1") @PathVariable Integer assetId) throws Exception;

    
    @Operation(
        description = "Endpoint for variable-asset info retrieval",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "OK: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = AssetResponse.class))
            )

        }
    )
    @GetMapping(
        path = "/{assetId}",
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<AssetResponse> getAsset(
        @Parameter(description = "asset id to be retrieved", example = "1") @PathVariable Integer assetId) throws Exception;

    
    @Operation(
        description = "Endpoint for asset creation",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "CREATED: la solicitud se realizó correctamente",
                content = @Content(schema = @Schema(implementation = AssetResponse.class))
            )

        }
    )
    @PostMapping(
        path = "/add",
        consumes = MediaType.APPLICATION_JSON_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    ResponseEntity<AssetResponse> createAsset(
        @Parameter(
            description = "asset id to be retrieved", 
            required = true,
            schema = @Schema(implementation = CreateAssetRequest.class)
        )
        @RequestBody
        @Valid
        @NotNull final CreateAssetRequest createAssetRequest) throws Exception;

}
