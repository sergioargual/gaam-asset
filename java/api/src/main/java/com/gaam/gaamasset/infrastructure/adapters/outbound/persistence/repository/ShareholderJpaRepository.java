package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;

@Repository
public interface ShareholderJpaRepository extends JpaRepository<Shareholder, Integer>, JpaSpecificationExecutor<Shareholder> {

}
