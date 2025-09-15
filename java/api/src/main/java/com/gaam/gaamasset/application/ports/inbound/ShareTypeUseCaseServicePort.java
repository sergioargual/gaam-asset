package com.gaam.gaamasset.application.ports.inbound;

import java.util.List;

import org.springframework.validation.annotation.Validated;

import com.gaam.gaamasset.domain.entity.ActiveShareholderEntity;
import com.gaam.gaamasset.domain.entity.ShareInfoOnTheMarketEntity;

@Validated
public interface ShareTypeUseCaseServicePort {
   
    public List<ShareInfoOnTheMarketEntity> getSharesInfo();

}
