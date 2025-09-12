DROP TABLE IF EXISTS shareholder;

CREATE TABLE shareholder
(
	shareholder_id numeric(10) NOT NULL,
	shareholder_first_name varchar(250) NOT NULL,
	surname_1 VARCHAR(250),
	surname_2 VARCHAR(250),
	email VARCHAR(250),
	is_legal_entity bool NULL,
  	CONSTRAINT shareholder_pk PRIMARY KEY (shareholder_id)
	

);


