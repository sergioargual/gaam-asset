package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name="asset")
public class Asset {

    @Id
    @Column(name="asset_id")
    private int assetId;

    @Column(name="name")
	private String name;

    @Column(name="description")
	private String description;

    @Column(name="sector")
	private String sector;

    @Column(name="isin")
	private String isin;

    @Column(name="ticker")
	private String ticker;

    @Column(name="url_web")
	private String urlWeb;

    @Column(name="market_exchange")
	private String marketExchange;

    @Column(name="asset_type_cod")
	private String assetTypeCod;

    @Column(name="total_equity")
	private Integer totalEquity;

}
