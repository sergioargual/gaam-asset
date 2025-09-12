DROP TABLE IF EXISTS asset; 


CREATE TABLE asset 
(
	asset_id numeric(10) NOT NULL,
	name varchar(250) NOT NULL,
	description varchar(250),
	sector varchar(250),
	isin varchar(250) NOT NULL,
	ticker varchar(250) NOT NULL,
	url_web varchar(250),
	market_exchange varchar(250),
	asset_type_cod varchar(250) NOT NULL,
	total_equity numeric(10) NOT NULL,

	CONSTRAINT asset_pk PRIMARY KEY (asset_id),
	FOREIGN KEY (asset_type_cod) REFERENCES asset_type(asset_type_cod) ON DELETE CASCADE
);