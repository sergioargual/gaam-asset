package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.AssetDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@RequestMapping("${api.endpoints.assetDataManagement.mapping}")
@AllArgsConstructor
@Validated
@Slf4j
public class AssetDataRestControllerAdapterImpl implements AssetDataRestControllerAdapter{

    @Override
    public ResponseEntity<SharesByShareholdersResponse> getFixAssets() throws Exception {
        // TODO Auto-generated method stub
        return null;
    }

    @Override
    public ResponseEntity<SharesByShareholdersResponse> getVariableAssets() throws Exception {
        // TODO Auto-generated method stub
        return null;
    }
    
}
