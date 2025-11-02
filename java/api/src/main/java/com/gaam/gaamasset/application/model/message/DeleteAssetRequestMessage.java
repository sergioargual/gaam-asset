package com.gaam.gaamasset.application.model.message;

import com.gaam.gaamasset.infrastructure.configuration.message.Message;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DeleteAssetRequestMessage implements Message<String> {
    
    private static final long serialVersionUID = 1L;

    private String id;

    private Integer assetId;
}
