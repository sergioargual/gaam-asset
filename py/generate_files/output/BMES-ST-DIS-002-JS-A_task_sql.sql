DELETE FROM task_sql WHERE task_id IN (1063);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1063, 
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
    1063, 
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
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1063, 
    'TB_DETAIL', 
    'DECLARE v_date_end DATE DEFAULT DATE("$(vFecha)");

DECLARE v_date_start DATE DEFAULT DATE_ADD(DATE_TRUNC(v_date_end, YEAR), INTERVAL -1 YEAR) -1; 

WITH 
his_art AS (
SELECT DISTINCT  
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY NUM_ART ORDER BY NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	NUM_TYPART, 
	COD_GAMART
FROM
	`lz-bmes-prod-datalake-esbm`.ProductCatalogBmes.TH018_RAR_ARTICLE
),
stk AS (
SELECT 
	NUM_STORE, 
	NUM_ART, 
	NUM_SUPPLIER, 
	TOP_RESTOCK, 
	QTY_STOCK, 
	QTY_ORDERED_INPROGRESS, 
	DATE_RECEP_MIN
FROM 
	StockBmes.VA018_STOCK_STORE_ARTICLE_DAY AS stk
WHERE
	stk.NUM_STORE > 1 AND stk.NUM_STORE < 87 AND 
	stk.DATE_STOCK = v_date_end
),
orders AS (
SELECT 
	ent.num_ett AS NUM_STORE,
	lig.NUM_ART
FROM 
	`dfdp-teradata6y.StoreOrdersBmes.TF018_CMA_ENT` AS ent		
	INNER JOIN `dfdp-teradata6y.StoreOrdersBmes.TF018_CMA_LIG` AS lig ON (
 		lig.num_bu = ent.num_bu AND 
		lig.num_typett = ent.num_typett AND
		lig.num_ett = ent.num_ett AND  
		lig.num_cdemag = ent.num_cdemag AND 
        lig.DAT_CRECDEMAG = ent.DAT_CRECDEMAG)
WHERE   
	ent.NUM_ETT > 1 AND ent.NUM_ETT < 87 AND
	ent.DAT_CRECDEMAG BETWEEN v_date_start AND v_date_end
GROUP BY 1, 2
), 
impl AS (
SELECT 
	stk.NUM_ART, 
	COUNT(DISTINCT stk.NUM_STORE) AS QTY_STORES
FROM  
	stk
	INNER JOIN orders ON (orders.NUM_STORE = stk.NUM_STORE AND orders.NUM_ART = stk.NUM_ART)
WHERE 
	DATE_RECEP_MIN IS NOT NULL AND 
	stk.TOP_RESTOCK = 1
GROUP BY 1
)
SELECT 
	store.COD_STORE, 
	COD_SECTOR, 
	art.NUM_SECTION AS NUM_RAY, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	typ.DESC_TYPE AS LIB_TYP,
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	his_art.COD_GAMART,
	art.DATE_CREATION AS DAT_CREPROD, 
	stk.NUM_SUPPLIER AS COD_FOU, 
	sup.DESC_SUPPLIER AS LIB_FOU, 
	IF(DATE_RECEP_MIN_REAL IS NOT NULL AND stk.DATE_RECEP_MIN IS NULL, ''Sí'', NULL) AS TOP_FALTANTE, 
	COALESCE(QTY_STORES, 0) AS QTE_ETT_RECEPCION
FROM  
	stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN `dfdp-teradata6y.ProductCatalogBmes.TA018_RAR_ART` as art2 ON (art2.num_art = stk.num_art) 
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)	
	INNER JOIN DictionaryBmes.VD018_DICC_SUPPLIER AS sup ON (sup.NUM_SUPPLIER = stk.NUM_SUPPLIER)
	INNER JOIN his_art ON (
		his_art.num_art = stk.num_art AND 
		v_date_end BETWEEN his_art.date_start AND his_art.date_end
	)
	LEFT JOIN impl ON (impl.num_art = stk.num_art)
	LEFT JOIN orders ON (orders.NUM_STORE = stk.NUM_STORE AND orders.NUM_ART = stk.NUM_ART)
	LEFT JOIN `lz-bmes-prod-datalake-esbm`.StoreSuppliersProductBmes.TA018_AMF_STORE_ARTICLE_RECEP AS frecep ON (frecep.NUM_STORE = stk.NUM_STORE AND frecep.NUM_ART = stk.NUM_ART)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	his_art.NUM_TYPART = 1 AND 
	art.DATE_CREATION >= v_date_start and 
	art2.TOP_BLOCDE = 0 AND 
	stk.TOP_RESTOCK = 1 AND 
	stk.QTY_STOCK = 0 AND 
	QTY_ORDERED_INPROGRESS = 0 AND  
	(orders.NUM_ART IS NULL OR stk.DATE_RECEP_MIN IS NULL)
	AND 1=1
ORDER BY 
	COALESCE(QTY_STORES, 0) DESC 
; ', 
    'TABLE'
);
