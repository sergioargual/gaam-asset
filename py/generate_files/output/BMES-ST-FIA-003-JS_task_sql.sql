DELETE FROM task_sql WHERE task_id IN (3000, 3001, 3002);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3000, 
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
    3000, 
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
	AND NUM_STORE BETWEEN 2 AND 13
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3000, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
--DECLARE v_date DATE DEFAULT DATE("2023-06-30");

SELECT 
	store.COD_STORE,
	COD_SECTOR, 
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
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, MONTH) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 2 AND 13
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
HAVING SUM(QTY_LOSSES) <> 0
ORDER BY
	MNT_MERMA_ABS DESC
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3001, 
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
    3001, 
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
	AND NUM_STORE BETWEEN 14 AND 25
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3001, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
--DECLARE v_date DATE DEFAULT DATE("2023-06-30");

SELECT 
	store.COD_STORE,
	COD_SECTOR, 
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
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, MONTH) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 14 AND 25
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
HAVING SUM(QTY_LOSSES) <> 0
ORDER BY
	MNT_MERMA_ABS DESC
; ', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3002, 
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
    3002, 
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
	AND NUM_STORE >= 26
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3002, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
--DECLARE v_date DATE DEFAULT DATE("2023-06-30");

SELECT 
	store.COD_STORE,
	COD_SECTOR, 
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
	INNER JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, MONTH) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE >= 26
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
HAVING SUM(QTY_LOSSES) <> 0
ORDER BY
	MNT_MERMA_ABS DESC
; ', 
    'TABLE'
);
