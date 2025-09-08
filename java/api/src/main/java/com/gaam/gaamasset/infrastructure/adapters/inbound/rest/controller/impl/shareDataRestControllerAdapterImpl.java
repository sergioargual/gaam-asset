package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.impl;

import java.util.ArrayList;
import java.util.List;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.controller.ShareDataRestControllerAdapter;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholderResponse;
import com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response.SharesByShareholdersResponse;

import lombok.AllArgsConstructor;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@RequestMapping("${api.endpoints.shareDataManagement.mapping}")
@AllArgsConstructor
@Validated
@Slf4j
public class ShareDataRestControllerAdapterImpl implements ShareDataRestControllerAdapter{

    /**
     * 
     * @param
     * @return
     * @throws Exception 
     * 
     */
    @Override
    public ResponseEntity<SharesByShareholdersResponse> getSharesByShareholder() {

        SharesByShareholderResponse sharesByShareholderResponse = 
        new SharesByShareholderResponse("shareholderId");

        List<SharesByShareholderResponse> sharesByShareholderList = new ArrayList<>();
        sharesByShareholderList.add(sharesByShareholderResponse);

        
        SharesByShareholdersResponse responseBody = 
        new SharesByShareholdersResponse(sharesByShareholderList);

        return ResponseEntity.ok(responseBody);
    }

}
