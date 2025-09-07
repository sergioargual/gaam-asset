DROP TABLE IF EXISTS share_type; 

CREATE TABLE share_type
(
	share_type_id NUMERIC(2) NOT NULL,
    share_name VARCHAR(250),
	vote_rights NUMERIC(10) NOT NULL,
	quantity numeric(10),
	
	CONSTRAINT share_type_pk PRIMARY KEY (share_type_id)
);