DROP TABLE IF EXISTS share_exchange; 

CREATE TABLE share_exchange
(
	share_exchange_id numeric(10) NOT NULL,
    shareholder_id numeric(10) NOT NULL,
	share_type_id NUMERIC(2) NOT NULL,
	share_exchange_quantity numeric(10),
	datetime_update TIMESTAMPTZ NOT NULL,

	CONSTRAINT share_exchange_pk PRIMARY KEY (share_exchange_id),
	FOREIGN KEY (shareholder_id) REFERENCES shareholder(shareholder_id) ON DELETE CASCADE,
	FOREIGN KEY (share_type_id) REFERENCES share_type(share_type_id) ON DELETE CASCADE
);