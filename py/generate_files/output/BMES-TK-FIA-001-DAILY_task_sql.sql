DELETE FROM task_sql WHERE task_id IN (2);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2, 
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
    2, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
	COD_STORE, 
	DESC_STORE
FROM 
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE
WHERE 
	DATE_OPENING <= v_date 
ORDER BY 1', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
  LIGCAI.DAT_TIC as DATE_TKT,  
  LIGCAI.NUM_ETT as NUM_STORE,
  COD_STORE, 
  DESC_STORE, 
  LIGCAI.NUM_ART as NUM_ART,
  DESC_ART, 
  art.NUM_SECTION, 
  sum(LIGCAI.MNT_TTCDEVBU) as AMOUNT_SALES_TAX,
  sum(LIGCAI.QTE_ART) as QTY_SALES,
  count(distinct CONCAT(ligcai.DAT_VTE, ''-'', ligcai.NUM_CAI, ''-'', ligcai.NUM_TIC)) as QTY_TKT
FROM 
	`dfdp-teradata6y.SalesBmes.TF018_VTE_LIGTICCAI` LIGCAI
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = ligcai.num_ett)
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = ligcai.num_art)
WHERE 
	DAT_VTE = v_date AND 
	LIGCAI.num_art > 49000000 AND 
	LIGCAI.num_art < 49999999
GROUP BY 1,2,3,4,5,6,7
ORDER BY 2,5
;', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
  LIGCAI.DAT_TIC as DATE_SALES,  
  LIGCAI.NUM_ETT as NUM_STORE,
  COD_STORE, 
  DESC_STORE, 
  LIGCAI.NUM_ART as NUM_ART,
  DESC_ART,
  LIGCAI.NUM_TIC AS NUM_TKT, 
  LIGCAI.DAT_TIC as DATE_TKT, 
  LIGCAI.NUM_HOT AS NUM_CASHIER, 
  LIGCAI.NUM_CAI AS NUM_CASH, 
  LIGCAI.NUM_BULVTE AS NUM_SALES_NOTE,
  LIGCAI.COD_EANART AS COD_EAN, 
  LIGCAI.NUM_MATCV as LDAP,
  art.NUM_SECTION, 
  sum(LIGCAI.MNT_TTCDEVBU) as AMOUNT_SALES_TAX,
  sum(LIGCAI.QTE_ART) as QTY_SALES
FROM 
	`dfdp-teradata6y.SalesBmes.TF018_VTE_LIGTICCAI` LIGCAI
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = ligcai.num_ett)
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = ligcai.num_art)
WHERE 
	DAT_VTE = v_date AND 
	LIGCAI.num_art > 49000000 AND 
	LIGCAI.num_art < 49999999 	
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14
ORDER BY 2,5
; ', 
    'TABLE'
);
