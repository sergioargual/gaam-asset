package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import java.sql.Date;
import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name="share_exchange")
public class ShareExchange {
    
    @Id
    @Column(name="share_exchange_id")
	private int shareExchangeId;

    @JsonBackReference
    @ManyToOne
	@JoinColumn(name="shareholder_id")
	private Shareholder shareholder;

	@Column(name="share_exchange_quantity")
	private int shareExchangeQuantity;

	@Column(name="datetime_update")
	private Timestamp datetimeUpdate;

	@JsonBackReference
    @ManyToOne
	@JoinColumn(name="share_type_id")
	private ShareType shareType;

}
