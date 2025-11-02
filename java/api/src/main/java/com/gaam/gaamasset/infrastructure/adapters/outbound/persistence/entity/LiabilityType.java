package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;


@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name="liability_type")
public class LiabilityType {

    @Id
    @Column(name="liability_type_cod")
    private String liabilityTypeCod;

    @Column(name="liability_type_desc")
    private String  liabilityTypeDesc;
}
