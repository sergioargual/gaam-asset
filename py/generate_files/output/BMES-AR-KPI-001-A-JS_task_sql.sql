DELETE FROM task_sql WHERE task_id IN (3035);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3035, 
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
    3035, 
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
    3035, 
    'TB_MONTH', 
    'DECLARE v_date_end DATE DEFAULT DATE("$(vFecha)");

DECLARE v_date_start DATE DEFAULT DATE_TRUNC(v_date_end, MONTH); 

WITH 
vte_y AS (
SELECT 
	vte.NUM_STORE,
	art.NUM_SECTION, 
	vte.NUM_ART, 
	SUM(vte.AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	SalesBmes.VA018_SALES_STORE_ARTICLE_DAY AS vte
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = vte.num_art)
WHERE 
	art.TOP_2080 = 1 AND
	vte.TOP_STORE_SE = 1 AND 
	vte.DATE_SALES BETWEEN v_date_start AND v_date_end
GROUP BY 1, 2, 3
), 
vte_py AS (
SELECT 
	vte.NUM_STORE, 
	art.NUM_SECTION, 
	vte.NUM_ART, 
	SUM(vte.AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	SalesBmes.VA018_SALES_STORE_ARTICLE_DAY AS vte
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = vte.num_art)
WHERE 
	art.TOP_2080 = 1 AND
	vte.TOP_STORE_SE = 1 AND 
	vte.DATE_SALES BETWEEN DATE_ADD(v_date_start, INTERVAL -1 YEAR) AND DATE_ADD(v_date_end, INTERVAL -1 YEAR)
GROUP BY 1, 2, 3
),
sec_y AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	vte_y
GROUP BY 1, 2
), 
sec_py AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	vte_py
GROUP BY 1, 2
), 
step1 AS (
SELECT 
	store.NUM_STORE, 
	art.NUM_ART, 
	COALESCE(vte_y.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_TAX, 
	COALESCE(vte_py.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_TAX_PY,
	COALESCE(sec_y.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_SEC_TAX, 
	COALESCE(sec_py.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_SEC_TAX_PY 
FROM 
	DictionaryBmes.VD018_DICC_STORE AS store,
	DictionaryBmes.VD018_DICC_ARTICLE AS art
	LEFT JOIN vte_y ON (
		vte_y.NUM_STORE = store.NUM_STORE AND 
		vte_y.NUM_ART = art.NUM_ART 
	)
	LEFT JOIN vte_py ON (
		vte_py.NUM_STORE = store.NUM_STORE AND 
		vte_py.NUM_ART = art.NUM_ART 
	)
	LEFT JOIN sec_y ON (
		sec_y.NUM_STORE = store.NUM_STORE AND 
		sec_y.NUM_SECTION = art.NUM_SECTION
	)
	LEFT JOIN sec_py ON (
		sec_py.NUM_STORE = store.NUM_STORE AND 
		sec_py.NUM_SECTION = art.NUM_SECTION
	)
WHERE 
	art.TOP_2080 = 1 AND 
	(COALESCE(vte_y.AMOUNT_SALES_TAX, 0) <> 0 OR COALESCE(vte_py.AMOUNT_SALES_TAX, 0) <> 0)
), 
step2 AS (
SELECT 
	*, 
	SAFE_DIVIDE(AMOUNT_SALES_TAX - AMOUNT_SALES_TAX_PY, AMOUNT_SALES_TAX_PY)  AS PRG_AMOUNT_SALES_TAX, 
	SAFE_DIVIDE(AMOUNT_SALES_SEC_TAX - AMOUNT_SALES_SEC_TAX_PY, AMOUNT_SALES_SEC_TAX_PY)  AS PRG_AMOUNT_SALES_SEC_TAX 
FROM 
	step1
)
SELECT 
	store.COD_STORE, 
	COD_SECTOR, 
	art.NUM_SECTION,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	typ.DESC_TYPE AS LIB_TYP,
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART,
	art.COD_GAMMA AS COD_GAMART, 
	PRG_AMOUNT_SALES_TAX AS PRG_SALES_NET_N_SE2 
FROM 
	step2
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = step2.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = step2.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	COALESCE(PRG_AMOUNT_SALES_TAX, 999999) < PRG_AMOUNT_SALES_SEC_TAX
	AND 1=1
ORDER BY 
	store.COD_STORE, 
	art.COD_SUBTYPE, 
	art.NUM_ART
; 
', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3035, 
    'TB_YTD', 
    'DECLARE v_date_end DATE DEFAULT DATE("$(vFecha)");

DECLARE v_date_start DATE DEFAULT DATE_TRUNC(v_date_end, YEAR); 

WITH 
vte_y AS (
SELECT 
	vte.NUM_STORE,
	art.NUM_SECTION, 
	vte.NUM_ART, 
	SUM(vte.AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	SalesBmes.VA018_SALES_STORE_ARTICLE_DAY AS vte
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = vte.num_art)
WHERE 
	art.TOP_2080 = 1 AND
	vte.TOP_STORE_SE = 1 AND 
	vte.DATE_SALES BETWEEN v_date_start AND v_date_end
GROUP BY 1, 2, 3
), 
vte_py AS (
SELECT 
	vte.NUM_STORE, 
	art.NUM_SECTION, 
	vte.NUM_ART, 
	SUM(vte.AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	SalesBmes.VA018_SALES_STORE_ARTICLE_DAY AS vte
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = vte.num_art)
WHERE 
	art.TOP_2080 = 1 AND
	vte.TOP_STORE_SE = 1 AND 
	vte.DATE_SALES BETWEEN DATE_ADD(v_date_start, INTERVAL -1 YEAR) AND DATE_ADD(v_date_end, INTERVAL -1 YEAR)
GROUP BY 1, 2, 3
),
sec_y AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	vte_y
GROUP BY 1, 2
), 
sec_py AS (
SELECT 
	NUM_STORE, 
	NUM_SECTION, 
	SUM(AMOUNT_SALES_TAX) AS AMOUNT_SALES_TAX
FROM 
	vte_py
GROUP BY 1, 2
), 
step1 AS (
SELECT 
	store.NUM_STORE, 
	art.NUM_ART, 
	COALESCE(vte_y.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_TAX, 
	COALESCE(vte_py.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_TAX_PY,
	COALESCE(sec_y.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_SEC_TAX, 
	COALESCE(sec_py.AMOUNT_SALES_TAX, 0) AS AMOUNT_SALES_SEC_TAX_PY 
FROM 
	DictionaryBmes.VD018_DICC_STORE AS store,
	DictionaryBmes.VD018_DICC_ARTICLE AS art
	LEFT JOIN vte_y ON (
		vte_y.NUM_STORE = store.NUM_STORE AND 
		vte_y.NUM_ART = art.NUM_ART 
	)
	LEFT JOIN vte_py ON (
		vte_py.NUM_STORE = store.NUM_STORE AND 
		vte_py.NUM_ART = art.NUM_ART 
	)
	LEFT JOIN sec_y ON (
		sec_y.NUM_STORE = store.NUM_STORE AND 
		sec_y.NUM_SECTION = art.NUM_SECTION
	)
	LEFT JOIN sec_py ON (
		sec_py.NUM_STORE = store.NUM_STORE AND 
		sec_py.NUM_SECTION = art.NUM_SECTION
	)
WHERE 
	art.TOP_2080 = 1 AND 
	(COALESCE(vte_y.AMOUNT_SALES_TAX, 0) <> 0 OR COALESCE(vte_py.AMOUNT_SALES_TAX, 0) <> 0)
), 
step2 AS (
SELECT 
	*, 
	SAFE_DIVIDE(AMOUNT_SALES_TAX - AMOUNT_SALES_TAX_PY, AMOUNT_SALES_TAX_PY)  AS PRG_AMOUNT_SALES_TAX, 
	SAFE_DIVIDE(AMOUNT_SALES_SEC_TAX - AMOUNT_SALES_SEC_TAX_PY, AMOUNT_SALES_SEC_TAX_PY)  AS PRG_AMOUNT_SALES_SEC_TAX 
FROM 
	step1
)
SELECT 
	store.COD_STORE, 
	COD_SECTOR, 
	art.NUM_SECTION AS NUM_RAY,
	art.COD_SUBTYPE AS S_SS_T_ST, 
	typ.DESC_TYPE AS LIB_TYP,
	art.NUM_ART, 
	art.DESC_ART AS LIB_ART,
	art.COD_GAMMA AS COD_GAMART, 
	PRG_AMOUNT_SALES_TAX AS PRG_SALES_NET_N_SE2, 
	PRG_AMOUNT_SALES_SEC_TAX
FROM 
	step2
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = step2.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = step2.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	COALESCE(PRG_AMOUNT_SALES_TAX, 999999) < PRG_AMOUNT_SALES_SEC_TAX
	AND 1=1
ORDER BY 
	store.COD_STORE, 
	art.COD_SUBTYPE, 
	art.NUM_ART
; 
', 
    'TABLE'
);
