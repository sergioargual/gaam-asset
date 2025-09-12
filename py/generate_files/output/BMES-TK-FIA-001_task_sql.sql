DELETE FROM task_sql WHERE task_id IN (5);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    5, 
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
    5, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
  LIGCAI.NUM_ETT as NUM_STORE,
  DESC_STORE, 
  LIGCAI.NUM_ART as NUM_ART,
  DESC_ART, 
  sum(LIGCAI.MNT_TTCDEVBU) as AMOUNT_SALES_TAX,
  sum(LIGCAI.QTE_ART) as QTY_SALES,
  count(distinct CONCAT(ligcai.DAT_VTE, "-", ligcai.NUM_CAI, "-", ligcai.NUM_TIC)) as QTY_TKT,
  LIGCAI.DAT_TIC as DATE_TKT, 
  art.NUM_SECTION 
FROM 
	`dfdp-teradata6y.SalesBmes.TF018_VTE_LIGTICCAI` LIGCAI
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = ligcai.num_ett)
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = ligcai.num_art)
WHERE 
	DAT_VTE BETWEEN DATE_ADD(v_date, INTERVAL -6 DAY) and v_date AND 
	LIGCAI.num_art > 49000000 AND 
	LIGCAI.num_art < 49999999
	AND 1=1
GROUP BY 1,2,3,4,8,9
ORDER BY 1,8,3
;', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    5, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
  LIGCAI.NUM_ETT as NUM_STORE,
  DESC_STORE, 
  LIGCAI.NUM_ART as NUM_ART,
  DESC_ART,
  sum(LIGCAI.MNT_TTCDEVBU) as AMOUNT_SALES_TAX,
  sum(LIGCAI.QTE_ART) as QTY_SALES,
  LIGCAI.NUM_TIC AS NUM_TKT, 
  LIGCAI.DAT_TIC as DATE_TKT, 
  LIGCAI.NUM_HOT AS NUM_CASHIER, 
  LIGCAI.NUM_CAI AS NUM_CASH, 
  LIGCAI.NUM_BULVTE AS NUM_SALES_NOTE,
  LIGCAI.COD_EANART AS COD_EAN, 
  LIGCAI.NUM_MATCV as LDAP, 
  art.NUM_SECTION 
FROM 
	`dfdp-teradata6y.SalesBmes.TF018_VTE_LIGTICCAI` LIGCAI
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = ligcai.num_ett)
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = ligcai.num_art)
WHERE 
	DAT_VTE BETWEEN DATE_ADD(v_date, INTERVAL -6 DAY) and v_date AND 
	LIGCAI.num_art > 49000000 AND 
	LIGCAI.num_art < 49999999
	AND 1=1
GROUP BY 1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14
ORDER BY 1,8,3
; ', 
    'TABLE'
);
