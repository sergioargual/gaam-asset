package com.gaam.gaamasset.application.ports.outbound;

import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;

public interface DocumentRepositoryPort {

    Page<Document> findAll(Specification<Document> spec, Pageable pageable);

    Optional<Document> findById(int documentId);

    void save(Document document);
}
