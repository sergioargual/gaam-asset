package com.gaam.gaamasset.application.ports.outbound;

import java.util.List;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareType;

public interface ShareTypeRepositoryPort {

    List<ShareType> findAllSharesType();

}
