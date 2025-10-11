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
public class AssetRequestMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

    private String id;
    
    private String assetId;
}
