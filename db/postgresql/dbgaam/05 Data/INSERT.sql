INSERT INTO public.share_exchance
(share_exchance_id, shareholder_id, share_type_id, share_exchance_quantity, datetime_update)
VALUES(0, 0, 0, 1000, '2016-06-22 19:10:25-07');

INSERT INTO public.share_exchance
(share_exchance_id, shareholder_id, share_type_id, share_exchance_quantity, datetime_update)
VALUES(1, 0, 0, -500, '2017-06-22 19:10:25-07');

INSERT INTO public.share_exchance
(share_exchance_id, shareholder_id, share_type_id, share_exchance_quantity, datetime_update)
VALUES(2, 1, 0, 2000, '2016-06-22 19:10:25-07');

INSERT INTO public.asset_type
(asset_type_cod, asset_type_desc)
VALUES('V', 'Variable');

INSERT INTO public.asset_type
(asset_type_cod, asset_type_desc)
VALUES('F', 'Fix');

INSERT INTO public.asset
(asset_id, "name", description, sector, isin, ticker, url_web, market_exchange, asset_type_cod, total_equity)
VALUES(0, 'Realty Income Corporation', 'Realty Income Corporation specializes in the ownership, development and management of commercial and industrial real estate assets located in the USA and in Puerto Rico.', 'REIT', 'US7561091049', 'O', 'http://www.realtyincome.com', 'NYSE', 'V', 875211050);

INSERT INTO public.asset_exchance
(asset_exchance_id, asset_id, equity_exchance_quantity, datetime_exchange_update)
VALUES(0, 0, 1000, '2025-09-07 19:10:25-07');

INSERT INTO public.asset_exchance
(asset_exchance_id, asset_id, equity_exchance_quantity, datetime_exchange_update)
VALUES(1, 0, -100, '2025-09-07 19:20:25-07');

INSERT INTO public.asset_value
(asset_value_id, asset_id, share_value, datetime_update)
VALUES(0, 0, 57.95, '2025-09-05 19:20:25-07');

INSERT INTO public.asset_value
(asset_value_id, asset_id, share_value, datetime_update)
VALUES(1, 0, 58.28, '2025-09-6 19:20:25-07');

INSERT INTO public.asset_value
(asset_value_id, asset_id, share_value, datetime_update)
VALUES(2, 0, 59.29, '2025-09-07 19:20:25-07');