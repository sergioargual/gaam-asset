package com.gaam.gaamasset.infrastructure.adapters.inbound.specification;

import org.springframework.data.jpa.domain.Specification;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Liability;

public class LiabilitySpecifications {
    
    public static Specification<Liability> descriptionOrNameContains(String description) {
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

    public static Specification<Liability> liabilityTypeCod(String liabilityTypeCod) {
        return (root, query, criteriaBuilder) ->
                criteriaBuilder.equal(
                    criteriaBuilder.lower(root.get("liabilityTypeCod")),
                    liabilityTypeCod.toLowerCase()
                );
    }
}
