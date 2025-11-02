package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.ports.outbound.DocumentRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.DocumentJpaRepository;

import lombok.AllArgsConstructor;

@Repository
@AllArgsConstructor
public class DocumentRepositoryAdapter implements DocumentRepositoryPort {
    
    private final DocumentJpaRepository documentJpaRepository;
    
    @Override
    public void save(Document document) {
        
        documentJpaRepository.save(document);
    }

    @Override
    public Page<Document> findAll(Specification<Document> spec, Pageable pageable) {
        
        return documentJpaRepository.findAll(Specification.where(spec), pageable);
    }

    @Override
    public Optional<Document> findById(int documentId) {
        
        return documentJpaRepository.findById(documentId);
    }
    
}
