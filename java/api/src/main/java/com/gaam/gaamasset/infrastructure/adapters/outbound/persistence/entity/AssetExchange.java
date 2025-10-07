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
@Table(name="asset_exchange")
public class AssetExchange {

    @Id
    @Column(name="asset_exchange_id")
    private int assetExchangeId;

    @Column(name="asset_id")
	private Integer assetId;

    @Column(name="equity_exchange_quantity")
	private Integer equityExchangeQuantity;

    @Column(name="datetime_exchange_update")
	private Timestamp datetimeExchangeUpdate;
}
