package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.ShareExchange;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;

@Repository
public interface ShareExchangeJpaRepository extends JpaRepository<ShareExchange, Integer>, JpaSpecificationExecutor<ShareExchange> {
    
    @Query(value=
        "SELECT * " +
        "FROM share_exchange " +
        "WHERE shareholder_id=:shareholderId", nativeQuery = true)
    List<ShareExchange> findAllActiveShareholders(Integer shareholderId);
    
}
