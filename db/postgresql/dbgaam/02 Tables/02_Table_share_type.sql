DROP TABLE IF EXISTS share_type; 

CREATE TABLE share_type
(
	share_type_id numeric(10) NOT NULL,
	name varchar(250) NOT NULL,
    vote_right numeric(10) NOT NULL,
	total_amount numeric(10)

	CONSTRAINT share_type_pk PRIMARY KEY (share_type_id)
);
