package com.gaam.gaamasset.infrastructure.adapters.outbound.rest.impl;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.stereotype.Repository;

import com.gaam.gaamasset.application.ports.outbound.ShareholderRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Shareholder;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.repository.ShareholderJpaRepository;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Repository
@Slf4j
@AllArgsConstructor
public class ShareholderRepositoryAdapter implements ShareholderRepositoryPort {

    private final ShareholderJpaRepository shareholderJpaRepository;

    @Override
    public List<Integer> findAllShareholdersId() {
        
        List<Shareholder> shareholderList =
        shareholderJpaRepository.findAll();

        log.info("[INFO] Found {} shareholders in the database", shareholderList.size());

        List<Integer> shareholderIdList = shareholderList.stream()
            .map(shareholder -> shareholder.getShareholderId()).collect(Collectors.toList());

        return shareholderIdList;
        
    }

    @Override
    public Optional<Shareholder> findById(Integer id) {
        
        return shareholderJpaRepository.findById(id);
    }

    


}
    
