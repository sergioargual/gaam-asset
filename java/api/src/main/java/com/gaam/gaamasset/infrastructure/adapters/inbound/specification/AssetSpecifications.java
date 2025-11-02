package com.gaam.gaamasset.infrastructure.adapters.inbound.specification;

import org.springframework.data.jpa.domain.Specification;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Asset;

public class AssetSpecifications {
    public static Specification<Asset> descriptionOrNameContains(String description) {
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

    public static Specification<Asset> assetTypeCod(String assetTypeCod) {
        return (root, query, criteriaBuilder) ->
                criteriaBuilder.equal(
                    criteriaBuilder.lower(root.get("assetTypeCod")),
                    assetTypeCod.toLowerCase()
                );
    }
}
