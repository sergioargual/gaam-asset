DELETE FROM task_sql WHERE task_id IN (1000, 1001, 1002, 1003, 1004, 1005, 1006, 1007, 1008);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1000, 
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
    1000, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 2 AND 5
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1000, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 2 AND 5
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1000, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 2 AND 5
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1001, 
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
    1001, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 6 AND 9
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1001, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 6 AND 9
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1001, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 6 AND 9
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1002, 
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
    1002, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 10 AND 13
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1002, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 10 AND 13
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1002, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 10 AND 13
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1003, 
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
    1003, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 14 AND 17
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1003, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 14 AND 17
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1003, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 14 AND 17
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1004, 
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
    1004, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 18 AND 21
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1004, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 18 AND 21
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1004, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 18 AND 21
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1005, 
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
    1005, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 22 AND 25
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1005, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 22 AND 25
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1005, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 22 AND 25
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1006, 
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
    1006, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 26 AND 29
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1006, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 26 AND 29
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1006, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 26 AND 29
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1007, 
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
    1007, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE BETWEEN 30 AND 33
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1007, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 30 AND 33
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1007, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE BETWEEN 30 AND 33
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1008, 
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
    1008, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	COD_STORE,
	DESC_STORE, 
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR
WHERE 
	DATE_OPENING <= v_date AND 
	COD_SECTOR <> ''99''
	AND NUM_STORE >= 34
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1008, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
WITH 
stk_sec AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_SECTION
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1, 2
),
stk_st AS (
SELECT 
	NUM_STORE, 
	SUM(stk.AMOUNT_STOCK_PRICE_STD) AS AMOUNT_STOCK_PRICE_STD_STORE
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE 
	stk.DATE_STOCK = v_date
GROUP BY 1
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION,
	AMOUNT_STOCK_PRICE_STD_SECTION,
	AMOUNT_STOCK_PRICE_STD_STORE, 
	COUNT(DISTINCT stk.num_art) AS QTE_REF_SSTK,
	SUM(stk.AMOUNT_STOCK_TOXIC) AS MNT_SSTK_PV
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN stk_sec ON (stk_sec.NUM_STORE = stk.NUM_STORE AND stk_sec.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN stk_st ON (stk_st.NUM_STORE = stk.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)		
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE >= 34
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4, 5, 6, 7
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1008, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
orders_inprogress AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	MIN(NUM_ORDER_MAX) AS NUM_ORDER_MAX, 
	SUM(QTY_ORDERS_INPROGRESS) AS QTY_ORDERS_INPROGRESS,
	SUM(QTY_ORDERED_INPROGRESS) AS QTY_ORDERED_INPROGRESS, 
	MIN(DATE_DELIVERY_MAX) AS DATE_DELIVERY_MAX
FROM 
	((
	SELECT 
		NUM_STORE, 
		NUM_ART, 
		CAST(NULL AS INT64) AS NUM_ORDER_MAX, 
		COUNT(DISTINCT NUM_ORDER) AS QTY_ORDERS_INPROGRESS,
		SUM(QTY_ORDERED) AS QTY_ORDERED_INPROGRESS, 
		CAST(NULL AS DATE) AS DATE_DELIVERY_MAX
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	GROUP BY 1, 2
	) UNION ALL (
	SELECT DISTINCT 
		NUM_STORE, 
		NUM_ART, 
		FIRST_VALUE(NUM_ORDER) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
		CAST(NULL AS INT64) AS QTY_ORDERS_INPROGRESS,
		CAST(NULL AS NUMERIC) AS QTY_ORDERED_INPROGRESS, 
		FIRST_VALUE(DATE_DELIVERY_MAX) OVER (PARTITION BY NUM_STORE, NUM_ART ORDER BY NUM_STORE, NUM_ART, DATE_DELIVERY_MAX ASC) AS NUM_ORDER_MAX, 
	FROM 
		`lz-bmes-prod-datalake-esbm`.StoreOrdersBmes.TH018_CMA_STORE_ART_SUPPLIER_ORDER_INPROGRESS
	WHERE 
		DATE_LOAD = v_date
	))
GROUP BY 1, 2
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION,
	sec.DESC_SECTION, 
	typ.DESC_TYPE AS LIB_TYP,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	art.COD_GAMMA AS COD_GAMART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	ord.NUM_ORDER_MAX AS NUM_CDE_CRS, 
	ord.DATE_DELIVERY_MAX AS DAT_LIV_CRS, 
	COALESCE(stk.QTY_ORDERED_INPROGRESS, 0) AS QTE_CDE_CRS, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	IF(QTY_DAYS_ROTATION = 999, NULL, QTY_DAYS_ROTATION) as COBERTURA, 
	IF(COD_TYPE_SEG = 2, 
		QTY_STOCK, 
		IF(COALESCE(QTY_STOCK, 0) <> 0 AND QTY_DAYS_ROTATION > 150, 
			COALESCE(QTY_STOCK, 0) * (1 - (150 / QTY_DAYS_ROTATION)), 
			0
		)
	) as QTE_SSTK, 
	COALESCE(stk.AMOUNT_STOCK_TOXIC, 0) AS MNT_SSTK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D, 
	COALESCE(ACTIVE_SMPT, 0) as SMTP
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTION AS sec ON (sec.num_section = art.num_section)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN orders_inprogress AS ord ON (ord.NUM_STORE = stk.NUM_STORE AND ord.NUM_ART = stk.NUM_ART)
	LEFT JOIN `pro-rio-safe-data-bmes-dpsop`.safe_report.smpt_historic AS smpt ON (
		smpt.store_id = stk.NUM_STORE AND 
		smpt.product_id = stk.NUM_ART AND 
		v_date BETWEEN smpt.date_start AND smpt.date_end
	)
WHERE 
	stk.DATE_STOCK = v_date AND 
	COALESCE(AMOUNT_STOCK_TOXIC, 0) <> 0
	AND stk.NUM_STORE >= 34
ORDER BY art.NUM_SECTION, art.NUM_ART
; ', 
    'TABLE'
);
