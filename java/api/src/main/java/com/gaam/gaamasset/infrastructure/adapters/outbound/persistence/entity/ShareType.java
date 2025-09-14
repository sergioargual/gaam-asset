package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import com.fasterxml.jackson.annotation.JsonManagedReference;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name="share_type")
public class ShareType {
    
    @Id
    @Column(name="share_type_id")
	private int shareTypeId;

	@Column(name="name")
	private String shareTypeName;

	@Column(name="vote_right")
	private int voteRight;

	@Column(name="total_amount")
	private int totalAmount;

	@JsonManagedReference
    @OneToMany(mappedBy = "shareType", cascade = CascadeType.ALL, orphanRemoval = true, fetch=FetchType.EAGER)
    private List<ShareExchange> shareExchange;

}
