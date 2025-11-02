package com.gaam.gaamasset.domain.entity;

import java.util.UUID;

import org.springframework.stereotype.Component;

@Component
public class UuidProvider {
    
    public UUID generateUuid() {
        return UUID.randomUUID();
    }
}
