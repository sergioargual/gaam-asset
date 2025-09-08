DELETE FROM task_sql WHERE task_id IN (1045, 1046, 1047, 1048, 1049, 1050, 1051, 1052, 1053);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1045, 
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
    1045, 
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
    1045, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 2 AND 5
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1046, 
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
    1046, 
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
    1046, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 6 AND 9
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1047, 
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
    1047, 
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
    1047, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 10 AND 13
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1048, 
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
    1048, 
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
    1048, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 14 AND 17
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1049, 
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
    1049, 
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
    1049, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 18 AND 21
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1050, 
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
    1050, 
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
    1050, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 22 AND 25
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1051, 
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
    1051, 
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
    1051, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 26 AND 29
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1052, 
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
    1052, 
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
    1052, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE BETWEEN 30 AND 33
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1053, 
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
    1053, 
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
    1053, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
pmp AS (
SELECT DISTINCT 
    pcm.NUM_ETT AS NUM_STORE, 
    pcm.NUM_ART, 
	pcm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pcm.dat_debapp) OVER (PARTITION BY pcm.num_ett, pcm.num_art ORDER BY pcm.num_ett, pcm.num_art, pcm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
    pc.PRX_ACHFOU AS PRX_PMP
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACH AS pc 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PRXACHMAG AS pcm ON (
    	pcm.NUM_CEN = pc.NUM_CEN AND 
    	pcm.NUM_CDTACH = pc.NUM_CDTACH AND
    	pcm.NUM_ART = pc.NUM_ART
    )
WHERE pc.num_cen = 911 AND 
	pc.cod_sta = 1 AND 
    pcm.COD_STA = 1 AND 
    pc.NUM_TYPPRX = 7
), 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
), 
ean AS (
SELECT 
	NUM_FOUCOM, 
	NUM_ART,
	MAX(COD_EAN) AS COD_EAN
FROM 
	`dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ARTFOU
GROUP BY 1, 2 
)
SELECT 
	stk.DATE_STOCK, 
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.DATE_AVSART AS DAT_AVSART, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	COALESCE(stk.QTY_CONDITIONING, 0) AS QTE_CDMT, 
	ean.COD_EAN,
	stk.DATE_RECEP_MIN AS DAT_MIN_RECEP, 
	stk.TOP_RESTOCK AS NUM_TYPREAPPRO, 
	COALESCE(stk.QTY_STOCK, 0) AS QTE_STK, 
	COALESCE(stk.QTY_STOCK * PRX_PMP, 0) AS MNT_STK_PMP, 
	stk.AMOUNT_STOCK_PRICE_STD AS MNT_STK_PV, 
	COALESCE(stk.QTY_SALES_90D, 0) AS QTE_VTE_90D,
	IF(stk.QTY_DAYS_ROTATION=999, NULL, stk.QTY_DAYS_ROTATION) AS NUM_DIAS
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		stk.DATE_STOCK BETWEEN his_art.date_start AND his_art.date_end
	)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = art.num_section)	
	LEFT JOIN pmp ON (pmp.NUM_STORE = stk.NUM_STORE AND pmp.NUM_ART = stk.NUM_ART AND v_date BETWEEN pmp.dat_debapp AND pmp.dat_finapp)	
	LEFT JOIN ean ON (ean.NUM_FOUCOM = stk.NUM_SUPPLIER AND ean.NUM_ART = stk.NUM_ART)	
WHERE 
	stk.DATE_STOCK = v_date AND 
	(
		stk.TOP_RESTOCK <> 0 OR 
		stk.TOP_AVSART <> 1 OR 
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND (
		COALESCE(QTY_STOCK, 0) <> 0 OR
		COALESCE(QTY_SALES_90D, 0) <> 0
	) AND 
	COALESCE(QTY_STOCK, 0) < 0
	AND stk.NUM_STORE >= 34
ORDER BY art.COD_SUBTYPE, art.NUM_ART
; ', 
    'TABLE'
);
