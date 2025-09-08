DELETE FROM task_sql WHERE task_id IN (2009);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2009, 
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
    2009, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT
	COD_STORE, 
	DESC_STORE,	
	COD_SECTOR, 
	DESC_SECTOR
FROM 
	DictionaryBmes.VD018_DICC_STORE,
	`lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR 
WHERE 
	DATE_OPENING <= v_date  AND 
	COD_SECTOR <> ''99'' AND 
	COD_ZONE = ''MA''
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
    2009, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

DECLARE v_zone STRING DEFAULT ''MA''; 

WITH 
vte AS (
SELECT 
	COD_ZONE, 
	NUM_ART, 
	SUM(AMOUNT_SALES_TAX)  AS AMOUNT_SALES_TAX
FROM 
	SalesBmes.VA018_SALES_STORE_TKT_ARTICLE_DAY AS vte
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = vte.NUM_STORE)
WHERE 
	st.COD_ZONE <> ''SP'' AND
	DATE_SALES BETWEEN 
		DATE_ADD(DATE_TRUNC(v_date, MONTH), INTERVAL -6 MONTH) AND 
		DATE_TRUNC(v_date, MONTH) - 1
GROUP BY 1, 2
), 
prx_std as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pvm.dat_debapp) OVER (PARTITION BY pvm.num_ett, pvm.num_art ORDER BY pvm.num_ett, pvm.num_art, pvm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
	pv.prx_vte
from
	`dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTE` as pv
	INNER JOIN `dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTEMAG` AS pvm ON (
		pvm.NUM_CEN = pv.NUM_CEN AND 
		pvm.NUM_CDTVTE = pv.NUM_CDTVTE AND 
		pvm.NUM_ART = pv.NUM_ART
	)
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = pvm.NUM_ETT)
where 
	st.COD_ZONE <> ''SP'' AND
	pv.num_cen = 911 AND 
	pv.cod_sta = 1 AND 
	pvm.cod_sta = 1
),
prx_spe as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp,
	pvm.dat_finapp, 
	pv.prx_vte as prx_vte
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PVTEPRO AS pv 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PVTEMAGPRO AS pvm ON (
    	pvm.NUM_CEN = pv.NUM_CEN AND 
    	pvm.NUM_CDTVTE = pv.NUM_CDTVTE AND
    	pvm.NUM_ART = pv.NUM_ART
    )
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = pvm.NUM_ETT)
where
	st.COD_ZONE <> ''SP'' AND
	pv.num_cen = 911 AND 
	pv.cod_sta = 1 AND 
	pvm.cod_sta = 1
),
his_top AS (
SELECT DISTINCT  
	top.NUM_STORE, 
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY top.NUM_STORE, NUM_ART ORDER BY top.NUM_STORE, NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	TOP_RESTOCK
FROM
	`lz-bmes-prod-datalake-esbm`.StoreSuppliersProductBmes.TH018_AMF_RESTOCK AS top
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = top.NUM_STORE)
WHERE 
	st.COD_ZONE <> ''SP''
), 
step1 AS (
SELECT 
	st.COD_ZONE, 
	his_top.NUM_ART,
	art.COD_GAMMA AS COD_GAMART, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 4, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_4, -- MA
	COALESCE(MAX(IF(his_top.NUM_STORE = 7, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_7, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 11, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_11, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 12, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_12, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 18, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_18, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 24, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_24, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 14, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_14, -- SE
	COALESCE(MAX(IF(his_top.NUM_STORE = 23, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_23, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 9, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_9, -- BA
	COALESCE(MAX(IF(his_top.NUM_STORE = 20, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_20, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 28, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_28, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 34, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_34, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 29, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_29, -- AL
	COALESCE(MAX(IF(his_top.NUM_STORE = 31, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_31, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 17, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_17, -- BI
	COALESCE(MAX(IF(his_top.NUM_STORE = 30, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_30, 
	MAX(IF(his_top.NUM_STORE = 4, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_4, -- MA
	MAX(IF(his_top.NUM_STORE = 7, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_7, 
	MAX(IF(his_top.NUM_STORE = 11, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_11, 
	MAX(IF(his_top.NUM_STORE = 12, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_12,
	MAX(IF(his_top.NUM_STORE = 18, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_18, 
	MAX(IF(his_top.NUM_STORE = 24, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_24, 
	MAX(IF(his_top.NUM_STORE = 14, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_14, -- SE
	MAX(IF(his_top.NUM_STORE = 23, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_23, 
	MAX(IF(his_top.NUM_STORE = 9, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_9, -- BA
	MAX(IF(his_top.NUM_STORE = 20, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_20, 
	MAX(IF(his_top.NUM_STORE = 28, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_28, 
	MAX(IF(his_top.NUM_STORE = 34, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_34, 
	MAX(IF(his_top.NUM_STORE = 29, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_29, -- AL
	MAX(IF(his_top.NUM_STORE = 31, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_31, 
	MAX(IF(his_top.NUM_STORE = 17, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_17, -- BI
	MAX(IF(his_top.NUM_STORE = 30, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_30, 
	MAX(IF(his_top.NUM_STORE = 4, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_4, -- MA 
	MAX(IF(his_top.NUM_STORE = 7, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_7, 
	MAX(IF(his_top.NUM_STORE = 11, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_11, 
	MAX(IF(his_top.NUM_STORE = 12, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_12, 
	MAX(IF(his_top.NUM_STORE = 18, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_18, 
	MAX(IF(his_top.NUM_STORE = 24, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_24,
	MAX(IF(his_top.NUM_STORE = 14, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_14, -- SE
	MAX(IF(his_top.NUM_STORE = 23, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_23,
	MAX(IF(his_top.NUM_STORE = 9, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_9, -- BA
	MAX(IF(his_top.NUM_STORE = 20, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_20,
	MAX(IF(his_top.NUM_STORE = 28, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_28,
	MAX(IF(his_top.NUM_STORE = 34, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_34,
	MAX(IF(his_top.NUM_STORE = 29, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_29, -- AL
	MAX(IF(his_top.NUM_STORE = 31, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_31, 
	MAX(IF(his_top.NUM_STORE = 17, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_17, -- BI
	MAX(IF(his_top.NUM_STORE = 30, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_30
FROM 
	prx_std 
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = prx_std.NUM_ETT)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.NUM_ART = prx_std.NUM_ART)
	LEFT JOIN his_top ON (
		his_top.num_store = prx_std.num_ett AND 
		his_top.num_art = prx_std.num_art AND 
		v_date BETWEEN his_top.DATE_START AND his_top.DATE_END
	)
	LEFT JOIN prx_spe ON (
		prx_spe.num_ett = prx_std.num_ett AND 
		prx_spe.num_art = prx_std.num_art AND 
		v_date BETWEEN prx_spe.dat_debapp AND prx_spe.dat_finapp
	)
WHERE 
	v_date BETWEEN prx_std.dat_debapp AND prx_std.dat_finapp AND 
	art.NUM_TYPE_ART = 1 AND 
	art.TOP_AVSART <> 1 AND 
	art.COD_GAMMA NOT IN (''I'', ''Q'', ''T'')
GROUP BY 1, 2, 3
), 
step2 AS (
SELECT 
	*, 
	IF( COD_ZONE = ''MA'' AND 
		IF(NUM_TYPREAPPRO_4 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_7 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_11 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_12 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_18 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_24 IN (1, 2), 1, 0) >= 2, 1,  
	IF( COD_ZONE = ''SE'' AND 
		IF(NUM_TYPREAPPRO_14 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_23 IN (1, 2), 1, 0) >= 2, 1,  
	IF( COD_ZONE = ''BA'' AND 
		IF(NUM_TYPREAPPRO_9 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_20 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_28 IN (1, 2), 1, 0) +
		IF(NUM_TYPREAPPRO_34 IN (1, 2), 1, 0) >= 2, 1, 
	IF( COD_ZONE = ''AL'' AND 
		IF(NUM_TYPREAPPRO_29 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_31 IN (1, 2), 1, 0) >= 2, 1,  
	IF( COD_ZONE = ''BI'' AND 
		IF(NUM_TYPREAPPRO_17 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_30 IN (1, 2), 1, 0) >= 2, 1,  
		0
	))))) as TOP_REF	
FROM 
	step1
), 
step3 AS (
SELECT 
	*, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_4 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_4 <> 0)), 1, 0) as TOP_DIF_4, -- MA
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_7 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_7 <> 0)), 1, 0) as TOP_DIF_7, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_11 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_11 <> 0)), 1, 0) as TOP_DIF_11, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_12 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_12 <> 0)), 1, 0) as TOP_DIF_12, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_18 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_18 <> 0)), 1, 0) as TOP_DIF_18, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_24 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_24 <> 0)), 1, 0) as TOP_DIF_24, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_14 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_14 <> 0)), 1, 0) as TOP_DIF_14, -- SE
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_23 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_23 <> 0)), 1, 0) as TOP_DIF_23, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_9 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_9 <> 0)), 1, 0) as TOP_DIF_9, -- BA
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_20 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_20 <> 0)), 1, 0) as TOP_DIF_20, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_28 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_28 <> 0)), 1, 0) as TOP_DIF_28,
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_34 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_34 <> 0)), 1, 0) as TOP_DIF_34,
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_29 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_29 <> 0)), 1, 0) as TOP_DIF_29, -- AL
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_31 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_31 <> 0)), 1, 0) as TOP_DIF_31,
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_17 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_17 <> 0)), 1, 0) as TOP_DIF_17, -- BI
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_30 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_30 <> 0)), 1, 0) as TOP_DIF_30	
FROM 
	step2
), 
step4 AS (
SELECT 
	*, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_7 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_7, 1, 0) AS TOP_DIF_4_7, -- MA
	IF (TOP_DIF_4 = 1 AND TOP_DIF_11 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_11, 1, 0) AS TOP_DIF_4_11, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_12 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_12, 1, 0) AS TOP_DIF_4_12, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_4_18, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_4_24, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_11 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_11, 1, 0) AS TOP_DIF_7_11, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_12 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_12, 1, 0) AS TOP_DIF_7_12, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_7_18, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_7_24, 
	IF (TOP_DIF_11 = 1 AND TOP_DIF_12 = 1 AND PRX_VTE_VIG_11 <> PRX_VTE_VIG_12, 1, 0) AS TOP_DIF_11_12, 
	IF (TOP_DIF_11 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_11 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_11_18, 
	IF (TOP_DIF_11 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_11 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_11_24, 
	IF (TOP_DIF_12 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_12 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_12_18, 
	IF (TOP_DIF_12 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_12 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_12_24, 
	IF (TOP_DIF_18 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_18 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_18_24, 
	IF (TOP_DIF_14 = 1 AND TOP_DIF_23 = 1 AND PRX_VTE_VIG_14 <> PRX_VTE_VIG_23, 1, 0) AS TOP_DIF_14_23, -- SE 
	IF (TOP_DIF_9 = 1 AND TOP_DIF_20 = 1 AND PRX_VTE_VIG_9 <> PRX_VTE_VIG_20, 1, 0) AS TOP_DIF_9_20, -- BA
	IF (TOP_DIF_9 = 1 AND TOP_DIF_28 = 1 AND PRX_VTE_VIG_9 <> PRX_VTE_VIG_28, 1, 0) AS TOP_DIF_9_28, 
	IF (TOP_DIF_9 = 1 AND TOP_DIF_34 = 1 AND PRX_VTE_VIG_9 <> PRX_VTE_VIG_34, 1, 0) AS TOP_DIF_9_34, 
	IF (TOP_DIF_20 = 1 AND TOP_DIF_28 = 1 AND PRX_VTE_VIG_20 <> PRX_VTE_VIG_28, 1, 0) AS TOP_DIF_20_28,
	IF (TOP_DIF_20 = 1 AND TOP_DIF_34 = 1 AND PRX_VTE_VIG_20 <> PRX_VTE_VIG_34, 1, 0) AS TOP_DIF_20_34,
	IF (TOP_DIF_28 = 1 AND TOP_DIF_34 = 1 AND PRX_VTE_VIG_28 <> PRX_VTE_VIG_34, 1, 0) AS TOP_DIF_28_34,
	IF (TOP_DIF_29 = 1 AND TOP_DIF_31 = 1 AND PRX_VTE_VIG_29 <> PRX_VTE_VIG_31, 1, 0) AS TOP_DIF_29_31,  -- AL
	IF (TOP_DIF_17 = 1 AND TOP_DIF_30 = 1 AND PRX_VTE_VIG_17 <> PRX_VTE_VIG_30, 1, 0) AS TOP_DIF_17_30 -- BI
FROM 
	step3
),
step5 AS (
SELECT 
	*, 
	IF(COD_ZONE = ''MA'' AND (
		TOP_DIF_4_7 + TOP_DIF_4_11 + TOP_DIF_4_12 + TOP_DIF_4_18 + TOP_DIF_4_24 + 
		TOP_DIF_7_11 + TOP_DIF_7_12 + TOP_DIF_7_18 + TOP_DIF_7_24 + 
		TOP_DIF_11_12 + TOP_DIF_11_18 + TOP_DIF_11_24 + 
		TOP_DIF_12_18 + TOP_DIF_12_24 + 
		TOP_DIF_18_24) > 0, 1, 
		IF(COD_ZONE = ''SE'' AND (TOP_DIF_14_23) > 0, 1, 
			IF(COD_ZONE = ''BA'' AND (TOP_DIF_9_20 + TOP_DIF_9_28 + TOP_DIF_9_34 + 
				TOP_DIF_20_28 + TOP_DIF_20_34 + 
				TOP_DIF_28_34) > 0, 1, 
				IF(COD_ZONE = ''AL'' AND (TOP_DIF_29_31) > 0, 1,
					IF(COD_ZONE = ''BI'' AND (TOP_DIF_17_30) > 0, 1,
						0
					)
				)
			)
		)
	) as TOP_DIF
FROM 
	step4
)
SELECT 
	step5.COD_ZONE, 
	st.COD_STORE, 
	COD_SECTOR, 
	art.NUM_SECTION AS NUM_RAY,
	SUM(TOP_REF) AS TOP_REF, 
	SUM(TOP_DIF) AS TOP_DIF
FROM 
	step5
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.COD_ZONE = step5.COD_ZONE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.NUM_ART = step5.NUM_ART)	
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	LEFT JOIN vte ON (
		vte.COD_ZONE = step5.COD_ZONE AND 
		vte.NUM_ART = step5.NUM_ART
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	step5.COD_ZONE = v_zone
--	AND st.NUM_STORE = 4 -- BORRAR 
GROUP BY 1, 2, 3, 4
ORDER BY 
	step5.COD_ZONE, 
	st.COD_STORE, 
	art.NUM_SECTION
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
    2009, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

DECLARE v_zone STRING DEFAULT ''MA''; 

WITH 
vte AS (
SELECT 
	COD_ZONE, 
	NUM_ART, 
	SUM(AMOUNT_SALES_TAX)  AS AMOUNT_SALES_TAX
FROM 
	SalesBmes.VA018_SALES_STORE_TKT_ARTICLE_DAY AS vte
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = vte.NUM_STORE)
WHERE 
	st.COD_ZONE <> ''SP'' AND
	DATE_SALES BETWEEN 
		DATE_ADD(DATE_TRUNC(v_date, MONTH), INTERVAL -6 MONTH) AND 
		DATE_TRUNC(v_date, MONTH) - 1
GROUP BY 1, 2
), 
prx_std as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pvm.dat_debapp) OVER (PARTITION BY pvm.num_ett, pvm.num_art ORDER BY pvm.num_ett, pvm.num_art, pvm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
	pv.prx_vte
from
	`dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTE` as pv
	INNER JOIN `dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTEMAG` AS pvm ON (
		pvm.NUM_CEN = pv.NUM_CEN AND 
		pvm.NUM_CDTVTE = pv.NUM_CDTVTE AND 
		pvm.NUM_ART = pv.NUM_ART
	)
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = pvm.NUM_ETT)
where 
	st.COD_ZONE <> ''SP'' AND
	pv.num_cen = 911 AND 
	pv.cod_sta = 1 AND 
	pvm.cod_sta = 1
),
prx_spe as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp,
	pvm.dat_finapp, 
	pv.prx_vte as prx_vte
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PVTEPRO AS pv 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PVTEMAGPRO AS pvm ON (
    	pvm.NUM_CEN = pv.NUM_CEN AND 
    	pvm.NUM_CDTVTE = pv.NUM_CDTVTE AND
    	pvm.NUM_ART = pv.NUM_ART
    )
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = pvm.NUM_ETT)
where
	st.COD_ZONE <> ''SP'' AND
	pv.num_cen = 911 AND 
	pv.cod_sta = 1 AND 
	pvm.cod_sta = 1
),
his_top AS (
SELECT DISTINCT  
	top.NUM_STORE, 
	NUM_ART, 
	DATE_HIS AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(DATE_HIS) OVER (PARTITION BY top.NUM_STORE, NUM_ART ORDER BY top.NUM_STORE, NUM_ART, DATE_HIS asc), INTERVAL -1 DAY), date(''9999-12-31'')) as DATE_END, 
	TOP_RESTOCK
FROM
	`lz-bmes-prod-datalake-esbm`.StoreSuppliersProductBmes.TH018_AMF_RESTOCK AS top
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = top.NUM_STORE)
WHERE 
	st.COD_ZONE <> ''SP''
), 
step1 AS (
SELECT 
	st.COD_ZONE, 
	his_top.NUM_ART,
	art.COD_GAMMA AS COD_GAMART, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 4, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_4, -- MA
	COALESCE(MAX(IF(his_top.NUM_STORE = 7, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_7, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 11, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_11, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 12, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_12, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 18, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_18, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 24, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_24, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 14, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_14, -- SE
	COALESCE(MAX(IF(his_top.NUM_STORE = 23, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_23, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 9, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_9, -- BA
	COALESCE(MAX(IF(his_top.NUM_STORE = 20, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_20, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 28, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_28, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 34, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_34, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 29, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_29, -- AL
	COALESCE(MAX(IF(his_top.NUM_STORE = 31, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_31, 
	COALESCE(MAX(IF(his_top.NUM_STORE = 17, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_17, -- BI
	COALESCE(MAX(IF(his_top.NUM_STORE = 30, his_top.TOP_RESTOCK, NULL)), 0) AS NUM_TYPREAPPRO_30, 
	MAX(IF(his_top.NUM_STORE = 4, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_4, -- MA
	MAX(IF(his_top.NUM_STORE = 7, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_7, 
	MAX(IF(his_top.NUM_STORE = 11, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_11, 
	MAX(IF(his_top.NUM_STORE = 12, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_12,
	MAX(IF(his_top.NUM_STORE = 18, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_18, 
	MAX(IF(his_top.NUM_STORE = 24, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_24, 
	MAX(IF(his_top.NUM_STORE = 14, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_14, -- SE
	MAX(IF(his_top.NUM_STORE = 23, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_23, 
	MAX(IF(his_top.NUM_STORE = 9, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_9, -- BA
	MAX(IF(his_top.NUM_STORE = 20, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_20, 
	MAX(IF(his_top.NUM_STORE = 28, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_28, 
	MAX(IF(his_top.NUM_STORE = 34, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_34, 
	MAX(IF(his_top.NUM_STORE = 29, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_29, -- AL
	MAX(IF(his_top.NUM_STORE = 31, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_31, 
	MAX(IF(his_top.NUM_STORE = 17, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_17, -- BI
	MAX(IF(his_top.NUM_STORE = 30, COALESCE(prx_spe.prx_vte, prx_std.prx_vte), NULL)) AS PRX_VTE_VIG_30, 
	MAX(IF(his_top.NUM_STORE = 4, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_4, -- MA 
	MAX(IF(his_top.NUM_STORE = 7, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_7, 
	MAX(IF(his_top.NUM_STORE = 11, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_11, 
	MAX(IF(his_top.NUM_STORE = 12, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_12, 
	MAX(IF(his_top.NUM_STORE = 18, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_18, 
	MAX(IF(his_top.NUM_STORE = 24, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_24,
	MAX(IF(his_top.NUM_STORE = 14, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_14, -- SE
	MAX(IF(his_top.NUM_STORE = 23, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_23,
	MAX(IF(his_top.NUM_STORE = 9, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_9, -- BA
	MAX(IF(his_top.NUM_STORE = 20, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_20,
	MAX(IF(his_top.NUM_STORE = 28, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_28,
	MAX(IF(his_top.NUM_STORE = 34, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_34,
	MAX(IF(his_top.NUM_STORE = 29, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_29, -- AL
	MAX(IF(his_top.NUM_STORE = 31, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_31, 
	MAX(IF(his_top.NUM_STORE = 17, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_17, -- BI
	MAX(IF(his_top.NUM_STORE = 30, prx_spe.dat_finapp, NULL)) AS DAT_FIN_SPE_30
FROM 
	prx_std 
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.NUM_STORE = prx_std.NUM_ETT)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.NUM_ART = prx_std.NUM_ART)
	LEFT JOIN his_top ON (
		his_top.num_store = prx_std.num_ett AND 
		his_top.num_art = prx_std.num_art AND 
		v_date BETWEEN his_top.DATE_START AND his_top.DATE_END
	)
	LEFT JOIN prx_spe ON (
		prx_spe.num_ett = prx_std.num_ett AND 
		prx_spe.num_art = prx_std.num_art AND 
		v_date BETWEEN prx_spe.dat_debapp AND prx_spe.dat_finapp
	)
WHERE 
	v_date BETWEEN prx_std.dat_debapp AND prx_std.dat_finapp AND 
	art.NUM_TYPE_ART = 1 AND 
	art.TOP_AVSART <> 1 AND 
	art.COD_GAMMA NOT IN (''I'', ''Q'', ''T'')
GROUP BY 1, 2, 3
), 
step2 AS (
SELECT 
	*, 
	IF( COD_ZONE = ''MA'' AND 
		IF(NUM_TYPREAPPRO_4 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_7 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_11 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_12 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_18 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_24 IN (1, 2), 1, 0) >= 2, 1,  
	IF( COD_ZONE = ''SE'' AND 
		IF(NUM_TYPREAPPRO_14 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_23 IN (1, 2), 1, 0) >= 2, 1,  
	IF( COD_ZONE = ''BA'' AND 
		IF(NUM_TYPREAPPRO_9 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_20 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_28 IN (1, 2), 1, 0) +
		IF(NUM_TYPREAPPRO_34 IN (1, 2), 1, 0) >= 2, 1, 
	IF( COD_ZONE = ''AL'' AND 
		IF(NUM_TYPREAPPRO_29 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_31 IN (1, 2), 1, 0) >= 2, 1,  
	IF( COD_ZONE = ''BI'' AND 
		IF(NUM_TYPREAPPRO_17 IN (1, 2), 1, 0) +   
		IF(NUM_TYPREAPPRO_30 IN (1, 2), 1, 0) >= 2, 1,  
		0
	))))) as TOP_REF	
FROM 
	step1
), 
step3 AS (
SELECT 
	*, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_4 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_4 <> 0)), 1, 0) as TOP_DIF_4, -- MA
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_7 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_7 <> 0)), 1, 0) as TOP_DIF_7, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_11 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_11 <> 0)), 1, 0) as TOP_DIF_11, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_12 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_12 <> 0)), 1, 0) as TOP_DIF_12, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_18 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_18 <> 0)), 1, 0) as TOP_DIF_18, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_24 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_24 <> 0)), 1, 0) as TOP_DIF_24, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_14 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_14 <> 0)), 1, 0) as TOP_DIF_14, -- SE
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_23 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_23 <> 0)), 1, 0) as TOP_DIF_23, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_9 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_9 <> 0)), 1, 0) as TOP_DIF_9, -- BA
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_20 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_20 <> 0)), 1, 0) as TOP_DIF_20, 
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_28 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_28 <> 0)), 1, 0) as TOP_DIF_28,
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_34 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_34 <> 0)), 1, 0) as TOP_DIF_34,
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_29 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_29 <> 0)), 1, 0) as TOP_DIF_29, -- AL
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_31 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_31 <> 0)), 1, 0) as TOP_DIF_31,
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_17 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_17 <> 0)), 1, 0) as TOP_DIF_17, -- BI
	IF(TOP_REF = 1 AND ((COD_GAMART = ''A'' AND NUM_TYPREAPPRO_30 = 1) OR (COD_GAMART <> ''A'' AND NUM_TYPREAPPRO_30 <> 0)), 1, 0) as TOP_DIF_30	
FROM 
	step2
), 
step4 AS (
SELECT 
	*, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_7 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_7, 1, 0) AS TOP_DIF_4_7, -- MA
	IF (TOP_DIF_4 = 1 AND TOP_DIF_11 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_11, 1, 0) AS TOP_DIF_4_11, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_12 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_12, 1, 0) AS TOP_DIF_4_12, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_4_18, 
	IF (TOP_DIF_4 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_4 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_4_24, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_11 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_11, 1, 0) AS TOP_DIF_7_11, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_12 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_12, 1, 0) AS TOP_DIF_7_12, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_7_18, 
	IF (TOP_DIF_7 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_7 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_7_24, 
	IF (TOP_DIF_11 = 1 AND TOP_DIF_12 = 1 AND PRX_VTE_VIG_11 <> PRX_VTE_VIG_12, 1, 0) AS TOP_DIF_11_12, 
	IF (TOP_DIF_11 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_11 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_11_18, 
	IF (TOP_DIF_11 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_11 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_11_24, 
	IF (TOP_DIF_12 = 1 AND TOP_DIF_18 = 1 AND PRX_VTE_VIG_12 <> PRX_VTE_VIG_18, 1, 0) AS TOP_DIF_12_18, 
	IF (TOP_DIF_12 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_12 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_12_24, 
	IF (TOP_DIF_18 = 1 AND TOP_DIF_24 = 1 AND PRX_VTE_VIG_18 <> PRX_VTE_VIG_24, 1, 0) AS TOP_DIF_18_24, 
	IF (TOP_DIF_14 = 1 AND TOP_DIF_23 = 1 AND PRX_VTE_VIG_14 <> PRX_VTE_VIG_23, 1, 0) AS TOP_DIF_14_23, -- SE 
	IF (TOP_DIF_9 = 1 AND TOP_DIF_20 = 1 AND PRX_VTE_VIG_9 <> PRX_VTE_VIG_20, 1, 0) AS TOP_DIF_9_20, -- BA
	IF (TOP_DIF_9 = 1 AND TOP_DIF_28 = 1 AND PRX_VTE_VIG_9 <> PRX_VTE_VIG_28, 1, 0) AS TOP_DIF_9_28, 
	IF (TOP_DIF_9 = 1 AND TOP_DIF_34 = 1 AND PRX_VTE_VIG_9 <> PRX_VTE_VIG_34, 1, 0) AS TOP_DIF_9_34, 
	IF (TOP_DIF_20 = 1 AND TOP_DIF_28 = 1 AND PRX_VTE_VIG_20 <> PRX_VTE_VIG_28, 1, 0) AS TOP_DIF_20_28,
	IF (TOP_DIF_20 = 1 AND TOP_DIF_34 = 1 AND PRX_VTE_VIG_20 <> PRX_VTE_VIG_34, 1, 0) AS TOP_DIF_20_34,
	IF (TOP_DIF_28 = 1 AND TOP_DIF_34 = 1 AND PRX_VTE_VIG_28 <> PRX_VTE_VIG_34, 1, 0) AS TOP_DIF_28_34,
	IF (TOP_DIF_29 = 1 AND TOP_DIF_31 = 1 AND PRX_VTE_VIG_29 <> PRX_VTE_VIG_31, 1, 0) AS TOP_DIF_29_31,  -- AL
	IF (TOP_DIF_17 = 1 AND TOP_DIF_30 = 1 AND PRX_VTE_VIG_17 <> PRX_VTE_VIG_30, 1, 0) AS TOP_DIF_17_30 -- BI
FROM 
	step3
),
step5 AS (
SELECT 
	*, 
	IF(COD_ZONE = ''MA'' AND (
		TOP_DIF_4_7 + TOP_DIF_4_11 + TOP_DIF_4_12 + TOP_DIF_4_18 + TOP_DIF_4_24 + 
		TOP_DIF_7_11 + TOP_DIF_7_12 + TOP_DIF_7_18 + TOP_DIF_7_24 + 
		TOP_DIF_11_12 + TOP_DIF_11_18 + TOP_DIF_11_24 + 
		TOP_DIF_12_18 + TOP_DIF_12_24 + 
		TOP_DIF_18_24) > 0, 1, 
		IF(COD_ZONE = ''SE'' AND (TOP_DIF_14_23) > 0, 1, 
			IF(COD_ZONE = ''BA'' AND (TOP_DIF_9_20 + TOP_DIF_9_28 + TOP_DIF_9_34 + 
				TOP_DIF_20_28 + TOP_DIF_20_34 + 
				TOP_DIF_28_34) > 0, 1, 
				IF(COD_ZONE = ''AL'' AND (TOP_DIF_29_31) > 0, 1,
					IF(COD_ZONE = ''BI'' AND (TOP_DIF_17_30) > 0, 1,
						0
					)
				)
			)
		)
	) as TOP_DIF
FROM 
	step4
)
SELECT 
	step5.COD_ZONE, 
	st.COD_STORE, 
	COD_SECTOR, 
	art.NUM_SECTION AS NUM_RAY, 
	art.COD_SUBTYPE AS S_SS_T_ST, 
	typ.DESC_TYPE AS LIB_TYP,
	step5.NUM_ART, 
	DESC_ART AS LIB_ART, 
	COD_GAMART, 
	AMOUNT_SALES_TAX AS MNT_NET_6M, 
	PRX_VTE_VIG_4, -- MA
	NUM_TYPREAPPRO_4,
	DAT_FIN_SPE_4,
	PRX_VTE_VIG_11,
	NUM_TYPREAPPRO_11,
	DAT_FIN_SPE_11,
	PRX_VTE_VIG_12,
	NUM_TYPREAPPRO_12,
	DAT_FIN_SPE_12,
	PRX_VTE_VIG_18,
	NUM_TYPREAPPRO_18,
	DAT_FIN_SPE_18,
	PRX_VTE_VIG_24,
	NUM_TYPREAPPRO_24,
	DAT_FIN_SPE_24,
	PRX_VTE_VIG_14, -- SE
	NUM_TYPREAPPRO_14,
	DAT_FIN_SPE_14,
	PRX_VTE_VIG_23,
	NUM_TYPREAPPRO_23,
	DAT_FIN_SPE_23,
	PRX_VTE_VIG_9, -- BA
	NUM_TYPREAPPRO_9,
	DAT_FIN_SPE_9,
	PRX_VTE_VIG_20,
	NUM_TYPREAPPRO_20,
	DAT_FIN_SPE_20,
	PRX_VTE_VIG_28,
	NUM_TYPREAPPRO_28,
	DAT_FIN_SPE_28,
	PRX_VTE_VIG_34,
	NUM_TYPREAPPRO_34,
	DAT_FIN_SPE_34, 
	PRX_VTE_VIG_29, -- AL
	NUM_TYPREAPPRO_29,
	DAT_FIN_SPE_29,
	PRX_VTE_VIG_31,
	NUM_TYPREAPPRO_31,
	DAT_FIN_SPE_31, 
	PRX_VTE_VIG_17, -- BI
	NUM_TYPREAPPRO_17,
	DAT_FIN_SPE_17,
	PRX_VTE_VIG_30,
	NUM_TYPREAPPRO_30,
	DAT_FIN_SPE_30
FROM 
	step5
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.COD_ZONE = step5.COD_ZONE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.NUM_ART = step5.NUM_ART)	
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)
	LEFT JOIN vte ON (
		vte.COD_ZONE = step5.COD_ZONE AND 
		vte.NUM_ART = step5.NUM_ART
	)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	TOP_DIF = 1 AND 
	step5.COD_ZONE = v_zone
	AND 1=1
ORDER BY 
	step5.COD_ZONE, 
	st.COD_STORE, 
	art.COD_SUBTYPE, 
	art.NUM_ART
; 
', 
    'TABLE'
);
