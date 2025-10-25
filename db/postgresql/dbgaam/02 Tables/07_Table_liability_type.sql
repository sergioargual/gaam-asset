DROP TABLE IF EXISTS liability_type; 


CREATE TABLE liability_type (
	liability_type_cod varchar(3) NULL,
	liability_type_desc varchar(250) NULL,
	CONSTRAINT liability_type_pk PRIMARY KEY (liability_type_cod)
);