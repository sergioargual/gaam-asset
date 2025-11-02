package com.gaam.gaamasset.infrastructure.configuration.platform;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.ResponseEntity;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

public interface ResponseEntityBuilder<D extends Dto<I>, I> {

    ResponseEntity<D> buildPostMappingResponse(D dtoToResponse);  
    ResponseEntity<D> buildGetMappingResponse(@Valid @NotNull D dtoToResponse);
    ResponseEntity<D> buildPutMappingResponse(D dtoToResponse);
    ResponseEntity<D> buildDeleteMappingResponse(D dtoToResponse);
    ResponseEntity<D> buildPatchMappingResponse(D dtoToResponse);
}
