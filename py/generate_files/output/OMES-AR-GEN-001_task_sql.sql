DELETE FROM task_sql WHERE task_id IN (37);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    37, 
    'DATE_LOAD', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
SELECT 	
	FORMAT_DATE("%F", v_date) AS DATE_LOAD;', 
    'SCALAR'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    37, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
	COD_STORE, 
	DESC_STORE
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE
WHERE 
	DATE_OPENING <= v_date 
	AND 1=1
ORDER BY 1', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    37, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
cli_post AS (
SELECT DISTINCT 
	CUSTOMER_ID, 
	FORMAT(''%05d'', SAFE_CAST(POSTALCODE AS INT64)) AS POSTALCODE
FROM (
	(
		SELECT DISTINCT 
			CLI.NUM_CLI AS CUSTOMER_ID, 
			POSTALCODE
		FROM 
			`dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_CLI` CLI
		    INNER JOIN `dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_CLIMOR` CLIMOR ON (
		        CLI.NUM_BU = CLIMOR.NUM_BU AND 
		        CLI.NUM_TYPIDTECH = CLIMOR.NUM_TYPIDTECH AND 
		        CLI.NUM_IDTECH = CLIMOR.NUM_IDTECH
		    )
			INNER JOIN `dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_CLIPHY` CLIPHY ON (
				CLI.NUM_BU = CLIPHY.NUM_BU AND 
				CLI.NUM_TYPIDTECH = CLIPHY.NUM_TYPIDTECH AND 
				CLI.NUM_IDTECH = CLIPHY.NUM_IDTECH AND 
				CLIPHY.COD_STA = 1
			)
			LEFT JOIN (
				SELECT DISTINCT 
					NUM_BU, 
					NUM_TYPIDTECH, 
					NUM_IDTECH, 
					NUM_CLIMOR, 
					FIRST_VALUE(COD_PST) OVER (PARTITION BY NUM_BU, NUM_TYPIDTECH, NUM_IDTECH, NUM_CLIMOR ORDER BY NUM_BU, NUM_TYPIDTECH, NUM_IDTECH, NUM_CLIMOR, adr.DAT_MAJPROD DESC) AS POSTALCODE
				FROM
					`dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_ADR` ADR
				WHERE
					adr.COD_STA = 1		
			) AS dir_emp ON (
				CLIMOR.NUM_BU = dir_emp.NUM_BU AND 
				CLIMOR.NUM_TYPIDTECH = dir_emp.NUM_TYPIDTECH AND 
				CLIMOR.NUM_IDTECH = dir_emp.NUM_IDTECH AND 
				CLIMOR.NUM_CLIMOR = dir_emp.NUM_CLIMOR
			)	
		WHERE
			CLI.NUM_TYPCLI = 1	
	) UNION ALL (
		SELECT DISTINCT 
			CLI.NUM_CLI AS CUSTOMER_ID, 
			POSTALCODE
		FROM 
			`dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_CLI` CLI
			INNER JOIN `dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_CLIPHY` CLIPHY ON (
				CLI.NUM_BU = CLIPHY.NUM_BU AND 
				CLI.NUM_TYPIDTECH = CLIPHY.NUM_TYPIDTECH AND 
				CLI.NUM_IDTECH = CLIPHY.NUM_IDTECH AND 
				CLIPHY.COD_STA = 1
			)
			LEFT JOIN (
				SELECT DISTINCT 
					NUM_BU, 
					NUM_TYPIDTECH, 
					NUM_IDTECH, 
					FIRST_VALUE(COD_PST) OVER (PARTITION BY NUM_BU, NUM_TYPIDTECH, NUM_IDTECH ORDER BY NUM_BU, NUM_TYPIDTECH, NUM_IDTECH, adr.DAT_MAJPROD DESC) AS POSTALCODE
				FROM
					`dfdp-teradata6y.CustomerCatalogBmes.TD018_RCL_ADR` ADR
				WHERE
					adr.COD_STA = 1	
			) AS dir_part ON (
				CLIPHY.NUM_BU = dir_part.NUM_BU AND 
				CLIPHY.NUM_TYPIDTECH = dir_part.NUM_TYPIDTECH AND 
				CLIPHY.NUM_IDTECH = dir_part.NUM_IDTECH
			)	
		WHERE 
			CLI.NUM_TYPCLI = 2
	)
) AS d
),
ord_channel as (
SELECT DISTINCT 
  ord.id AS ORDER_ID, 
  date(ord.checkout_date) as DATE_ORDER, 
  ord.customer_id, 
  ord.store_num as NUM_STORE_ORDER,
  ord.created_by AS LDAP
FROM 
  `maestro-data-bmes-dpsop.maestro.current_order` as ord
WHERE
    ord.status_code = ''INVOICED'' and 
	(
		(ord.creation_channel in (''STORE'', ''PROCHANNEL'') and 
		 EXISTS (
			SELECT 1
			FROM 
				`lz-bmes-prod-datalake-esbm`.BaseGeneriqueBmes.TD018_BAG_CHANNEL_PRO_LDAP as ldap
			WHERE 
				ldap.LDAP = ord.created_by and 
				ldap.NUM_STORE = ord.store_num and 
				date(ord.created_at) between ldap.DATE_START and ldap.DATE_END
			)
		) OR (
			date(ord.checkout_date) >= ''2022-04-04'' AND
			ord.creation_channel = ''PROCHANNEL''
		)
    ) AND 
    date(ord.checkout_date) between DATE_ADD(v_date, INTERVAL -7 DAY) AND v_date
),
transp AS (
SELECT
	orderId AS ORDER_ID,
	store AS NUM_STORE_REAL, 
	FORMAT(''%05d'', SAFE_CAST(POSTALCODE AS INT64)) AS POSTALCODE
FROM (
	SELECT DISTINCT 
		FIRST_VALUE(orderId) OVER (PARTITION BY store, orderId ORDER BY store, orderId, date_data desc) AS orderId, 
		FIRST_VALUE(store) OVER (PARTITION BY store, orderId ORDER BY store, orderId, date_data desc) AS store, 
		FIRST_VALUE(status) OVER (PARTITION BY store, orderId ORDER BY store, orderId, date_data desc) AS status, 
		FIRST_VALUE(statusGPE) OVER (PARTITION BY store, orderId ORDER BY store, orderId, date_data desc) AS statusGPE, 
		FIRST_VALUE(postalcode) OVER (PARTITION BY store, orderId ORDER BY store, orderId, date_data desc) AS postalcode  
	FROM 
		`lz-bmes-prod-datalake-esbm`.CustomerOrdersBmes.TF018_COR_PELIKANE_SERVICE AS plk
	WHERE 
		orderId IS NOT NULL AND 
		deliveryDateFrom between DATE_ADD(v_date, INTERVAL -7 DAY) AND v_date
	) AS o
WHERE 
	(o.status <> ''CANCELADO'' AND o.statusGPE <> ''CANCELADO'')
), 
step1 AS (
SELECT
	ord_channel.LDAP, 
	ord_channel.ORDER_ID, 
	ord_channel.NUM_STORE_ORDER, 
	transp.NUM_STORE_REAL, 
	COALESCE(transp.postalcode, cli_post.postalcode) AS ZIPCODE
FROM 
	ord_channel
	INNER JOIN transp ON (transp.order_id = ord_channel.order_id)
	LEFT JOIN cli_post ON (cli_post.customer_id = ord_channel.customer_id)
), 
step2 AS (
SELECT DISTINCT 
	step1.LDAP, 
	step1.ORDER_ID, 
	step1.ZIPCODE,
	step1.NUM_STORE_ORDER, 
	step1.NUM_STORE_REAL, 
	FIRST_VALUE(dist.num_store) OVER (PARTITION BY dist.ZIPCODE ORDER BY dist.ZIPCODE, dist.QTY_DISTANCE_MINUTE ASC) AS NUM_STORE_NEAREST
FROM 
	step1
	LEFT JOIN `lz-bmes-prod-datalake-esbm.BaseGeneriqueBmes.TD018_BAG_STORE_ZIPCODE_DISTANCE` as dist ON (
		dist.zipcode = step1.zipcode AND 
		dist.QTY_DISTANCE_MINUTE <> 0
	)
), 
step3 AS (
SELECT 
	step2.LDAP, 
	step2.ORDER_ID, 
	step2.ZIPCODE,
	step2.NUM_STORE_ORDER, 
	step2.NUM_STORE_REAL, 
	COALESCE(dist_real.QTY_DISTANCE_MINUTE, 1000) AS QTY_DISTANCE_MINUTE_REAL, 
	step2.NUM_STORE_NEAREST, 
	COALESCE(dist_nearest.QTY_DISTANCE_MINUTE, 1000) AS QTY_DISTANCE_MINUTE_NEAREST
FROM 
	step2
	LEFT JOIN `lz-bmes-prod-datalake-esbm.BaseGeneriqueBmes.TD018_BAG_STORE_ZIPCODE_DISTANCE` as dist_real ON (
		dist_real.num_store = step2.num_store_real AND 
		dist_real.zipcode = step2.zipcode AND 
		dist_real.QTY_DISTANCE_MINUTE <> 0 
	)
	LEFT JOIN `lz-bmes-prod-datalake-esbm.BaseGeneriqueBmes.TD018_BAG_STORE_ZIPCODE_DISTANCE` as dist_nearest ON (
		dist_nearest.num_store = step2.num_store_nearest AND 
		dist_nearest.zipcode = step2.zipcode AND 
		dist_nearest.QTY_DISTANCE_MINUTE <> 0
	)
)
SELECT 
	COD_STORE, 
	LDAP, 
	ORDER_ID, 
	ZIPCODE,
	NUM_STORE_NEAREST_END AS NUM_STORE_NEAREST,
	store_nearest.lib_ett AS DESC_STORE_NEAREST, 
	NUM_STORE_REAL,
	store_real.lib_ett AS DESC_STORE_REAL
FROM (
	SELECT 
		LDAP, 
		ORDER_ID, 
		ZIPCODE,
		NUM_STORE_ORDER, 
		NUM_STORE_REAL, 
		QTY_DISTANCE_MINUTE_REAL, 
		NUM_STORE_NEAREST, 
		QTY_DISTANCE_MINUTE_NEAREST,
		CASE 
			WHEN NUM_STORE_NEAREST IS NULL THEN NUM_STORE_REAL
			WHEN NUM_STORE_REAL = NUM_STORE_NEAREST THEN NUM_STORE_REAL 
			WHEN NUM_STORE_REAL <> NUM_STORE_NEAREST AND QTY_DISTANCE_MINUTE_REAL > QTY_DISTANCE_MINUTE_NEAREST THEN NUM_STORE_NEAREST
			ELSE NUM_STORE_REAL
		END AS NUM_STORE_NEAREST_END
	FROM 
		step3
	) AS t
	INNER JOIN `dfdp-teradata6y.BaseGeneriqueBmes.TD018_BAG_LIBETT` as store_real ON (store_real.num_ett = t.num_store_real and store_real.cod_lan = ''ES'') 
	INNER JOIN `dfdp-teradata6y.BaseGeneriqueBmes.TD018_BAG_LIBETT` as store_nearest ON (store_nearest.num_ett = t.num_store_nearest and store_nearest.cod_lan = ''ES'') 
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = NUM_STORE_NEAREST)
WHERE 
	NUM_STORE_REAL <> NUM_STORE_NEAREST_END
	AND 1=1
ORDER BY 
	COD_STORE, 
	store_nearest.lib_ett, 
	NUM_STORE_REAL,
	store_real.lib_ett,
	LDAP, 
	ORDER_ID, 
	ZIPCODE,
	NUM_STORE_NEAREST_END
; 
', 
    'TABLE'
);
