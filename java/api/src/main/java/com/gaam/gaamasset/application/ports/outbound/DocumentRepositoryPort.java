package com.gaam.gaamasset.application.ports.outbound;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;

public interface DocumentRepositoryPort {

    void save(Document document);
}
