package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name="liability")
public class Liability {

    @Id
    @SequenceGenerator(name = "sq_liability", sequenceName = "sq_liability", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sq_liability")
    @Column(name="liability_id")
    private int liabilityId;

    @Column(name="name")
	private String name;

    @Column(name="description")
	private String description;

    @Column(name="liability_type_cod")
	private String liabilityTypeCod;

    @Column(name="execution_date")
	private Timestamp executionDate;

    @Column(name="quantity")
	private double quantity;

}