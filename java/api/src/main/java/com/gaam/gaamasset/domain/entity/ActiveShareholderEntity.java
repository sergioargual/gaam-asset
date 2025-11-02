package com.gaam.gaamasset.domain.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
@AllArgsConstructor
public class ActiveShareholderEntity {
    private String name;
    private Integer totalSharesAmount;
    private Boolean isEntityLegal;
}
