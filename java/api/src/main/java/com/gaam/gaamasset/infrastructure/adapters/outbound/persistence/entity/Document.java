package com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity;

import java.math.BigInteger;
import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import com.fasterxml.jackson.annotation.JsonManagedReference;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name="document")
public class Document {
    
    @Id
    @SequenceGenerator(name = "sq_document", sequenceName = "sq_document", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sq_document")
    @Column(name="document_id")
    private int documentId;

    @Column(name="file_name")
	private String fileName;

    @Column(name="document_desc")
	private String description;

    @JsonManagedReference
    @ManyToOne
    @JoinColumn(name="bucket_id", referencedColumnName = "bucket_id")
	private Bucket bucket;

    @Column(name="mime_type")
	private String mimeType;

    @Column(name="size_byte")
	private BigInteger sizeByte;

     @Column(name="upload_date")
	private Timestamp uploadDate;

}
