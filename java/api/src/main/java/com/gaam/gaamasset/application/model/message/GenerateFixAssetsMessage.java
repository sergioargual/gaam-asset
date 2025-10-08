package com.gaam.gaamasset.application.model.message;

import java.util.List;

import com.gaam.gaamasset.domain.entity.FixAssetEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GenerateFixAssetsMessage implements Message<String> {
    
    private static final long serialVersionUID = 354545599668L;

    private String id;
    
    List<FixAssetEntity> fixAssetEntities;
}
