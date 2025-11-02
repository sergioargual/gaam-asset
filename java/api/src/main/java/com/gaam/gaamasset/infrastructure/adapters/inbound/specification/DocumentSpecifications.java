package com.gaam.gaamasset.infrastructure.adapters.inbound.specification;

import org.springframework.data.jpa.domain.Specification;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;

public class DocumentSpecifications {
    
    public static Specification<Document> descriptionOrNameContains(String description) {
        return (root, query, criteriaBuilder) ->
                criteriaBuilder.or(
                    criteriaBuilder.like(
                        criteriaBuilder.lower(root.get("name")),
                        "%" + description.toLowerCase() + "%"
                    ),
                    criteriaBuilder.like(
                        criteriaBuilder.lower(root.get("description")),
                        "%" + description.toLowerCase() + "%"
                    )
                );
    }
}
