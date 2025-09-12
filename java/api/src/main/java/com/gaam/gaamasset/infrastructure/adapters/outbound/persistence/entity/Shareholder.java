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
@Table(name="shareholder")
public class Shareholder {
    
	@Id
    @Column(name="shareholder_id")
	private int shareholderId;

	@Column(name="shareholder_first_name")
	private String shareholderFirstName;

	@Column(name="surname_1")
	private String surname1;

	@Column(name="surname_2")
	private String surname2;

	@Column(name="email")
	private String email;

	@Column(name="is_legal_entity")
	private Boolean legalEntity;

	@JsonManagedReference
    @OneToMany(mappedBy = "shareholder", cascade = CascadeType.ALL, orphanRemoval = true, fetch=FetchType.EAGER)
    private List<ShareExchange> shareExchange;

}
