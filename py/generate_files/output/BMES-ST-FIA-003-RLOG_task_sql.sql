DELETE FROM task_sql WHERE task_id IN (3003);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3003, 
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
    3003, 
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
    3003, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
--DECLARE v_date DATE DEFAULT DATE("2023-06-30");

SELECT 
	store.COD_STORE, 
	art.NUM_SECTION AS NUM_RAY, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	typ.DESC_TYPE AS LIB_TYP,
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART, 
	COD_TYPE_LOSSES AS COD_MERMA, 
	ABS(SUM(AMOUNT_LOSSES)) AS MNT_MERMA_ABS, 
	SUM(AMOUNT_LOSSES) AS MNT_MERMA,
	SUM(QTY_LOSSES) AS QTE_MERMA, 
FROM  
	`lz-bmes-prod-bigdata-esbm`.StockBmes.VA018_STOCK_STORE_ARTICLE_DAY_LOSSES AS stk
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = stk.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = stk.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)	
WHERE 
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, MONTH) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND 1=1
GROUP BY 1, 2, 3, 4, 5, 6, 7
HAVING SUM(QTY_LOSSES) <> 0
ORDER BY
	MNT_MERMA_ABS DESC
; ', 
    'TABLE'
);
