package com.gaam.gaamasset.application.ports.outbound;

import java.util.List;
import java.util.Optional;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;

public interface ShareExchangeRepositoryPort {


    List<ShareExchange> findExchanges(Integer id);

}
