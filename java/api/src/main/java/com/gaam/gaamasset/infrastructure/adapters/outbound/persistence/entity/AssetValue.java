package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name="asset_value")
public class AssetValue {

    @Id
    @Column(name="asset_id")
	private Integer assetId;

    @Column(name="share_value")
	private Integer shareValue;

    @Column(name="datetime_update")
	private Timestamp datetimeUpdate;
}
