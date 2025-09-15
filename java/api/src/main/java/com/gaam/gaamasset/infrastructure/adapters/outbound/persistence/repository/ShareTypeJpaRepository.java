package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareType;

@Repository
public interface ShareTypeJpaRepository extends JpaRepository<ShareType, Integer>, JpaSpecificationExecutor<ShareType>{


}
