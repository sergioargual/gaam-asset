DROP TABLE IF EXISTS liability; 


CREATE TABLE liability 
(
	liability_id numeric(10) NOT NULL,
	name varchar(250) NOT NULL,
	description varchar(250),
	liability_type_cod varchar(250) NOT NULL

	CONSTRAINT liability_pk PRIMARY KEY (liability_id),
	FOREIGN KEY (liability_type_cod) REFERENCES liability_type(liability_type_cod) ON DELETE CASCADE
);