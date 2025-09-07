DROP TABLE IF EXISTS asset_exchance; 

CREATE TABLE asset_exchance
(
	asset_exchance_id numeric(10) NOT NULL,
	asset_id numeric(10) NOT NULL,
	equity_exchance_quantity numeric(10),
	datetime_exchange_update TIMESTAMPTZ NOT NULL,

	CONSTRAINT asset_exchance_id PRIMARY KEY (asset_exchance_id),
	FOREIGN KEY (asset_id) REFERENCES asset(asset_id) ON DELETE CASCADE
);