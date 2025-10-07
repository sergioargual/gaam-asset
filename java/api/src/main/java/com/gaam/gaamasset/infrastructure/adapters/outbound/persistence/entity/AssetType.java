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
@Table(name="asset_type")
public class AssetType {

    @Id
    @Column(name="asset_type_cod")
    private String assetTypeCod;

    @Column(name="asset_type_desc")
    private String  assetTypeDesc;
}
