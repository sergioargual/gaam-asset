package com.gaam.gaamasset.domain.entity;

import java.sql.Timestamp;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
@AllArgsConstructor
public class LiabilityDomainEntity {

    private int liabilityId;
    
    private String name;

    private String description;

    private String liabilityTypeCod;

    private Timestamp executionDate;

	private double quantity;
}
