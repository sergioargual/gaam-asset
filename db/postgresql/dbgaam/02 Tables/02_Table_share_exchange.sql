DROP TABLE IF EXISTS share_exchance; 

CREATE TABLE share_exchance
(
	share_exchance_id numeric(10) NOT NULL,
    shareholder_id numeric(10) NOT NULL,
	share_type_id NUMERIC(2) NOT NULL,
	share_exchance_quantity numeric(10),
	datetime_update TIMESTAMPTZ NOT NULL,

	CONSTRAINT share_exchance_pk PRIMARY KEY (share_exchance_id),
	FOREIGN KEY (shareholder_id) REFERENCES shareholder(shareholder_id) ON DELETE CASCADE,
	FOREIGN KEY (share_type_id) REFERENCES share_type(share_type_id) ON DELETE CASCADE
);