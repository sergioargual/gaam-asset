DROP TABLE IF EXISTS asset_value; 


CREATE TABLE asset_value (
	asset_value_id numeric(10) NOT NULL,
    asset_id numeric(10) NOT NULL,
	share_value numeric(10) NOT NULL,
	datetime_update TIMESTAMPTZ NOT NULL,

	CONSTRAINT asset_value_pk PRIMARY KEY (asset_value_id),
	FOREIGN KEY (asset_id) REFERENCES asset(asset_id) ON DELETE CASCADE
);