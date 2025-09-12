DROP TABLE IF EXISTS asset_exchange; 

CREATE TABLE asset_exchange
(
	asset_exchange_id numeric(10) NOT NULL,
	asset_id numeric(10) NOT NULL,
	equity_exchange_quantity numeric(10),
	datetime_exchange_update TIMESTAMPTZ NOT NULL,

	CONSTRAINT asset_exchange_id PRIMARY KEY (asset_exchange_id),
	FOREIGN KEY (asset_id) REFERENCES asset(asset_id) ON DELETE CASCADE

);