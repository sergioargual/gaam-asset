DROP TABLE IF EXISTS document; 

CREATE TABLE public.document (
	document_id numeric(10) NOT NULL,
	file_name VARCHAR(255) NOT NULL,
	document_desc text NULL,
	bucket_id numeric(4) NULL,
	mime_type VARCHAR(100) NULL,
	size_byte BIGINT,
	upload_date TIMESTAMP,
	CONSTRAINT document_pk PRIMARY KEY (document_id),
	FOREIGN KEY (bucket_id) REFERENCES bucket(bucket_id)
);