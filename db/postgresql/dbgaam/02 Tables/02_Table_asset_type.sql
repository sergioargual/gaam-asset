DROP TABLE IF EXISTS asset_type; 


CREATE TABLE asset_type (
	asset_type_cod varchar(3) NULL,
	asset_type_desc varchar(250) NULL,
	CONSTRAINT asset_type_pk PRIMARY KEY (asset_type_cod)
);