package com.gaam.gaamasset.domain.entity;

import java.math.BigInteger;
import java.sql.Timestamp;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
@AllArgsConstructor
public class DocumentDomainEntity {

    private int documentId;

	private String fileName;

	private String description;

	private int bucketId;

	private String mimeType;

	private BigInteger sizeByte;

	private Timestamp uploadDate;
}
