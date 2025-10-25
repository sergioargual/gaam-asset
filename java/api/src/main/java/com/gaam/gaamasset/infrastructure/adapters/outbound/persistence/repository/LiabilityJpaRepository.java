package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Liability;

@Repository
public interface LiabilityJpaRepository extends JpaRepository<Liability, Integer>, JpaSpecificationExecutor<Liability>{

}
