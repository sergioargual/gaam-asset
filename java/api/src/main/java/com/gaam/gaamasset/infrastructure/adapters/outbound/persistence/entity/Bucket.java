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
@Table(name="bucket")
public class Bucket {

    @Id
    @Column(name="bucket_id")
    private int bucketId;

    @Column(name="bucket_desc")
	private String bucketDesc;

    @Column(name="bucket_path")
	private String bucketPath;
}
