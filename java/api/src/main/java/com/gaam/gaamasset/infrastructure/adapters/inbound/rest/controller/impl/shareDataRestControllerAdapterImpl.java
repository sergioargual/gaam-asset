package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.shareDataRestControllerAdapter;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@RequestMapping("${api.endpoints.dataManagement.mapping}")
@RequiredArgsConstructor
@Validated
@Slf4j
public class shareDataRestControllerAdapterImpl  implements shareDataRestControllerAdapter{

    /**
     * 
     * @param
     * @return
     * @throws Exception 
     * 
     */
    @Override
    @GetMapping(
        consumes = MediaType.APPLICATION_JSON_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<String> getShareValue(@Valid @NotNull String string) {
        // TODO Auto-generated method stub
        throw new UnsupportedOperationException("Unimplemented method 'getShareValue'");
    }

    private void validateRequestBody(String string) throws Exception{
        if(string == null){
            log.error("string, null");
            throw new Exception(string);

        }
    }
    
}
