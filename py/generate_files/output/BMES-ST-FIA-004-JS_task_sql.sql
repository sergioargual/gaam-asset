DELETE FROM task_sql WHERE task_id IN (3016, 3017, 3018, 3019, 3020, 3021, 3022, 3023, 3024);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3016, 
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
    3016, 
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
    3016, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 2 AND 5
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
    3017, 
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
    3017, 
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
    3017, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 6 AND 9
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
    3018, 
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
    3018, 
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
    3018, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 10 AND 13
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
    3019, 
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
    3019, 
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
    3019, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 14 AND 17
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
    3020, 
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
    3020, 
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
    3020, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 18 AND 21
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
    3021, 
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
    3021, 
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
    3021, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 22 AND 25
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
    3022, 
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
    3022, 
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
    3022, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 26 AND 29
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
    3023, 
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
    3023, 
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
    3023, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE BETWEEN 30 AND 33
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
    3024, 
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
    3024, 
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
    3024, 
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
	stk.DATE_MOV BETWEEN DATE_TRUNC(v_date, YEAR) AND v_date AND
	COD_TYPE_LOSSES IN (''RCT'', ''DMRT'', ''DMRB'')
	AND stk.NUM_STORE >= 34
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
HAVING SUM(QTY_LOSSES) <> 0
ORDER BY
	MNT_MERMA_ABS DESC
; ', 
    'TABLE'
);
