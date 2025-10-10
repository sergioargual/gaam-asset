package com.gaam.gaamasset.infrastructure.configuration.platform;

import java.util.Optional;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.context.annotation.Scope;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.infrastructure.configuration.dto.Dto;

@Validated
@Component
@Scope("prototype")
public class ResponseEntityBuilderImpl<D extends Dto<I>, I> implements ResponseEntityBuilder<D, I> {

    @Override
    public org.springframework.http.ResponseEntity<D> buildPostMappingResponse(D dtoToResponse) {
        return org.springframework.http.ResponseEntity
            .status(org.springframework.http.HttpStatus.CREATED)
            .body(dtoToResponse);
    }

    @Override
    public ResponseEntity<D> buildGetMappingResponse(@Valid @NotNull D dtoToResponse) {
        ResponseEntity response;
        if(Optional.ofNullable(dtoToResponse.getId()).isPresent()) {
            response = new ResponseEntity(dtoToResponse, this.getResponseHeaders(), HttpStatus.OK);
        } else {
            response = ResponseEntity.notFound().headers(this.getResponseHeaders()).build();
        }
        return response;
    }

    @Override
    public org.springframework.http.ResponseEntity<D> buildPutMappingResponse(D dtoToResponse) {
        return org.springframework.http.ResponseEntity
            .status(org.springframework.http.HttpStatus.OK)
            .body(dtoToResponse);
    }

    @Override
    public org.springframework.http.ResponseEntity<D> buildDeleteMappingResponse(D dtoToResponse) {
        ResponseEntity response;
        if(Optional.ofNullable(dtoToResponse.getId()).isPresent()) {
            response = new ResponseEntity(dtoToResponse, this.getResponseHeaders(), HttpStatus.OK);
        } else {
            response = ResponseEntity.notFound().headers(this.getResponseHeaders()).build();
        }
        return response;
    }

    @Override
    public org.springframework.http.ResponseEntity<D> buildPatchMappingResponse(D dtoToResponse) {
        return org.springframework.http.ResponseEntity
            .status(org.springframework.http.HttpStatus.OK)
            .body(dtoToResponse);
    }

    private HttpHeaders getResponseHeaders() {
        return this.addResponseHeaders(new HttpHeaders());
    };

    private HttpHeaders addResponseHeaders(HttpHeaders responseHeaders) {
        responseHeaders.add("Cache-Control", "no store, private, max-age=0");
        responseHeaders.add("Content-Type", "application/json");
        return responseHeaders;
    }
    
}
