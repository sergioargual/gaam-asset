DELETE FROM task_sql WHERE task_id IN (2000);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2000, 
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
    2000, 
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
	AND 1=1
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2000, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
vte AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(AMOUNT_SALES_TAX) AS AMOUNT_SALES_NET_ALM_SEC	
FROM  
	`lz-bmes-prod-bigdata-esbm`.SalesBmes.VA018_SALES_STORE_ARTICLE_DAY_MARGIN AS mrg
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = mrg.num_art)
WHERE 
	mrg.DATE_SALES BETWEEN v_date-6 AND v_date
GROUP BY 1, 2
)
SELECT
	store.COD_STORE, 
	COD_SECTOR,
	art.NUM_SECTION, 
	mrg.NUM_ART, 
	art.DESC_ART, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	SAFE_DIVIDE((SUM(AMOUNT_SALES_NOTAX) - SUM(AMOUNT_MARGIN)), SUM(QTY_SALES)) AS PRICE_DPLC, 
	SAFE_DIVIDE((SUM(AMOUNT_SALES_NOTAX_CENTRAL * (1 + TX_TVA))), SUM(QTY_SALES)) AS PRICE_PVA, 
	SAFE_DIVIDE((SUM(AMOUNT_SALES_NOTAX_BO * (1 + TX_TVA))), SUM(QTY_SALES)) AS PRICE_PVP_BO, 
	SUM(AMOUNT_MARGIN_BO) AS AMOUNT_MG_BO, 
	SAFE_DIVIDE(SUM(AMOUNT_MARGIN_BO), SUM(AMOUNT_SALES_NOTAX_BO)) AS PCT_MG_BO, 
	SUM(QTY_SALES) AS QTY_SALES, 
	SUM(AMOUNT_SALES_TAX) AS AMOUNT_SALES_NET, 
	SUM(AMOUNT_MARGIN) AS AMOUNT_MG, 
	SAFE_DIVIDE(SUM(AMOUNT_MARGIN), SUM(AMOUNT_SALES_NOTAX)) AS PCT_MG, 
	SUM(AMOUNT_SALES_NOTAX_BO) AS AMOUNT_SALES_NOTAX_BO, 
	SUM(AMOUNT_SALES_NOTAX) AS AMOUNT_SALES_NOTAX, 
	MAX(AMOUNT_SALES_NET_ALM_SEC) AS MAX_AMOUNT_SALES_NET
FROM  
	`lz-bmes-prod-bigdata-esbm`.SalesBmes.VA018_SALES_STORE_ARTICLE_DAY_MARGIN AS mrg
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = mrg.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = mrg.num_art)
	INNER JOIN vte ON (vte.NUM_STORE = mrg.NUM_STORE AND vte.NUM_SECTION = art.NUM_SECTION)
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	mrg.DATE_SALES BETWEEN v_date-6 AND v_date
	AND 1=1
GROUP BY 1, 2, 3, 4, 5, 6 
HAVING 
	AMOUNT_MG_BO < 0 AND 
	QTY_SALES > 0
ORDER BY AMOUNT_MG_BO ASC
; 
', 
    'TABLE'
);
