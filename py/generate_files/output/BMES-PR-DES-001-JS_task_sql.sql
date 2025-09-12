DELETE FROM task_sql WHERE task_id IN (1057);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1057, 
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
    1057, 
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
    1057, 
    'TB_DETAIL', 
    '--DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
DECLARE v_date DATE DEFAULT DATE("2023-06-26");

WITH 
vte AS (
SELECT
	vte.dat_vte,
	vte.num_ett,
	vte.num_cai, 
	vte.num_tic, 
	vte.num_hot, 
	vte.NUM_ART,
	COALESCE(SUM(vte.qte_art), 0) AS QTE_VTE,
	COALESCE(SUM(vte.mnt_ttcdevbu), 0) AS MNT_NET,
	COALESCE(SUM(vte.mnt_ht), 0) AS MNT_HT,
	COALESCE(SUM(vte.mnt_mrg), 0) AS MNT_MRG
FROM	
	`dfdp-teradata6y`.SalesBmes.TF018_VTE_LIGTICCAI as vte
	INNER JOIN `dfdp-teradata6y`.SalesBmes.TD018_VTE_TRN TRN ON (TRN.NUM_TYPTRN = vte.NUM_TYPTRN AND TRN.COD_TYPVTE <> 0) 
WHERE 
	vte.dat_vte = v_date
GROUP BY 1, 2, 3, 4, 5, 6
), 
rem AS (
SELECT
	dat_vte, 
	num_ett, 
	num_cai, 
	num_tic, 
	num_hot, 
	num_art,
	num_matcv AS num_mat, 
	COALESCE(SUM(IF(num_rem = 1, mnt_rem, NULL)), 0) AS MNT_REM_1, 
	COALESCE(SUM(IF(num_rem = 2, mnt_rem, NULL)), 0) AS MNT_REM_2, 
	COALESCE(SUM(IF(num_rem = 3, mnt_rem, NULL)), 0) AS MNT_REM_3, 
	COALESCE(SUM(IF(num_rem = 4, mnt_rem, NULL)), 0) AS MNT_REM_4, 
	COALESCE(SUM(IF(num_rem = 5, mnt_rem, NULL)), 0) AS MNT_REM_5, 
	COALESCE(SUM(IF(num_rem = 6, mnt_rem, NULL)), 0) AS MNT_REM_6, 
	COALESCE(SUM(IF(num_rem = 7, mnt_rem, NULL)), 0) AS MNT_REM_7, 
	COALESCE(SUM(IF(num_rem = 8, mnt_rem, NULL)), 0) AS MNT_REM_8, 
	COALESCE(SUM(IF(num_rem = 9, mnt_rem, NULL)), 0) AS MNT_REM_9, 
	COALESCE(SUM(IF(num_rem = 10, mnt_rem, NULL)), 0) AS MNT_REM_10, 
	COALESCE(SUM(IF(num_rem = 11, mnt_rem, NULL)), 0) AS MNT_REM_11, 
	COALESCE(SUM(IF(num_rem = 12, mnt_rem, NULL)), 0) AS MNT_REM_12, 
	COALESCE(SUM(IF(num_rem = 13, mnt_rem, NULL)), 0) AS MNT_REM_13, 
	COALESCE(SUM(IF(NUM_REM > 13 AND MNT_REM < 90, MNT_REM, NULL)), 0) as MNT_REM_RESTO_BO, 
	COALESCE(SUM(IF(NUM_REM >= 90, MNT_REM, NULL)), 0) as MNT_REM_STD
FROM 
	`dfdp-teradata6y`.SalesBmes.TF018_VTE_REMTICCAI REM
	INNER JOIN `dfdp-teradata6y`.SalesBmes.TD018_VTE_TRN TRN ON (TRN.NUM_TYPTRN = REM.NUM_TYPTRN)
WHERE 
	TRN.COD_TYPVTE <> 0 and
	DAT_VTE = v_date
GROUP BY 1, 2, 3, 4, 5, 6, 7
), 
prx_std as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp AS DATE_START, 
	COALESCE(DATE_ADD(LEAD(pvm.dat_debapp) OVER (PARTITION BY pvm.num_ett, pvm.num_art ORDER BY pvm.num_ett, pvm.num_art, pvm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) AS DATE_END, 
	pv.prx_vte AS PRX_VTE_STD
from
	`dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTE` as pv
	INNER JOIN `dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTEMAG` AS pvm ON (
		pvm.NUM_CEN = pv.NUM_CEN AND 
		pvm.NUM_CDTVTE = pv.NUM_CDTVTE AND 
		pvm.NUM_ART = pv.NUM_ART
	)
where 
	pv.num_cen = 911 AND 
	pv.cod_sta = 1 AND 
	pvm.cod_sta = 1
),
prx_spe as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp AS DATE_START,
	pvm.dat_finapp AS DATE_END, 
	pv.prx_vte as PRX_VTE_SPE
FROM 
	`dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PVTEPRO AS pv 
    INNER JOIN `dfdp-teradata6y`.StoreSuppliersProductBmes.TF018_AMF_PVTEMAGPRO AS pvm ON (
    	pvm.NUM_CEN = pv.NUM_CEN AND 
    	pvm.NUM_CDTVTE = pv.NUM_CDTVTE AND
    	pvm.NUM_ART = pv.NUM_ART
    )
where
	pv.num_cen = 911 AND 
	pv.cod_sta = 1 AND 
	pvm.cod_sta = 1
), 
step1 AS (
SELECT 
	vte.dat_vte,
	vte.num_ett,
	vte.num_cai, 
	vte.num_tic, 
	vte.num_hot, 
	rem.num_mat, 
	vte.NUM_ART,
	prx_std.PRX_VTE_STD,
	prx_spe.PRX_VTE_SPE, 
	iva.TX_TVA / 100 AS TX_TVA, 
	vte.QTE_VTE,
	vte.MNT_NET,
	vte.MNT_HT,
	vte.MNT_MRG, 
	rem.MNT_REM_1, 
	rem.MNT_REM_2, 
	rem.MNT_REM_3, 
	rem.MNT_REM_4, 
	rem.MNT_REM_5, 
	rem.MNT_REM_6, 
	rem.MNT_REM_7, 
	rem.MNT_REM_8, 
	rem.MNT_REM_9, 
	rem.MNT_REM_10, 
	rem.MNT_REM_11, 
	rem.MNT_REM_12, 
	rem.MNT_REM_13, 
	rem.MNT_REM_RESTO_BO, 
	rem.MNT_REM_STD	
FROM 
	vte
	INNER JOIN `dfdp-teradata6y.ProductCatalogBmes.TA018_RAR_ART` AS art ON (art.NUM_ART = vte.NUM_ART)
	INNER JOIN `dfdp-teradata6y.BaseGeneriqueBmes.TD018_BAG_TXTVA` iva ON (iva.num_pay = 11 AND iva.num_tva = art.NUM_TVA)
	LEFT JOIN rem ON (
		rem.dat_vte = vte.dat_vte AND 
		rem.num_ett = vte.num_ett AND
		rem.num_cai = vte.num_cai AND 
		rem.num_tic = vte.num_tic AND 
		rem.num_hot = vte.num_hot AND 
		rem.num_art = vte.num_art
	)
	LEFT JOIN prx_std ON (
		prx_std.num_ett = vte.num_ett AND 
		prx_std.num_art = vte.num_art AND 
		vte.dat_vte BETWEEN prx_std.date_start AND prx_std.date_end
	)	
	LEFT JOIN prx_spe ON (
		prx_spe.num_ett = vte.num_ett AND 
		prx_spe.num_art = vte.num_art AND 
		vte.dat_vte BETWEEN prx_spe.date_start AND prx_spe.date_end
	)
WHERE 
	art.NUM_TYPART = 1 AND 
	iva.dat_debapp = (
		SELECT MAX(iva2.dat_debapp)
		FROM `dfdp-teradata6y.BaseGeneriqueBmes.TD018_BAG_TXTVA` iva2
		WHERE iva2.num_pay = iva.num_pay AND iva2.num_tva = iva.num_tva
	)
), 
step2 AS (
SELECT 
	*, 
	IF(NUM_ETT = 19, IF(COALESCE(MNT_HT, 0) = 0, 0, Round(COALESCE(MNT_NET, 0) / COALESCE(MNT_HT, 0), 2) - 1), COALESCE(TX_TVA, 0)) as TX_TVA2	
FROM 
	step1
), 
step3 AS (
SELECT 
	*,
	IF(TX_TVA2 <> -1, COALESCE(MNT_HT, 0) + ((COALESCE(MNT_REM_6, 0) + COALESCE(MNT_REM_7, 0) + COALESCE(MNT_REM_8, 0) + COALESCE(MNT_REM_9, 0) + COALESCE(MNT_REM_10, 0) + COALESCE(MNT_REM_11, 0) + COALESCE(MNT_REM_12, 0) + COALESCE(MNT_REM_13, 0) + COALESCE(MNT_REM_RESTO_BO, 0)) / (1 + COALESCE(TX_TVA2, 0))), NULL) as MNT_HT_BO,
	IF(TX_TVA2 <> -1, COALESCE(MNT_MRG, 0) + ((COALESCE(MNT_REM_6, 0) + COALESCE(MNT_REM_7, 0) + COALESCE(MNT_REM_8, 0) + COALESCE(MNT_REM_9, 0) + COALESCE(MNT_REM_10, 0) + COALESCE(MNT_REM_11, 0) + COALESCE(MNT_REM_12, 0) + COALESCE(MNT_REM_13, 0) + COALESCE(MNT_REM_RESTO_BO, 0)) / (1 + COALESCE(TX_TVA2, 0))), NULL) as MNT_MRG_BO	
FROM 
	step2
), 
step4 AS (
SELECT 
	*, 
	MNT_HT_BO * (1 + TX_TVA2) AS MNT_NET_BO
FROM 
	step3
), 
step5 AS (
SELECT 
	*, 
	IF(MNT_NET_BO <> 0 AND SAFE_DIVIDE(-COALESCE(MNT_REM_10, 0), MNT_NET_BO) < -0.05, 1, 0) as TOP_REM_10, 
	IF(MNT_NET_BO <> 0 AND  SAFE_DIVIDE(-COALESCE(MNT_REM_11, 0), MNT_NET_BO) < -0.10, 1, 0) as TOP_REM_11, 
	IF(QTE_VTE <> 0 AND (((-COALESCE(MNT_REM_7, 0) / QTE_VTE) < -50) OR (MNT_MRG < 0 AND COALESCE(MNT_REM_7, 0) <> 0)), 1, 0) as TOP_REM_COM_7, 
	IF(QTE_VTE <> 0 AND (((-COALESCE(MNT_REM_8, 0) / QTE_VTE) < -50) OR (MNT_MRG < 0 AND COALESCE(MNT_REM_8, 0) <> 0)), 1, 0) as TOP_REM_COM_8, 
	IF(QTE_VTE <> 0 AND MNT_NET_BO <> 0 AND ((((-COALESCE(MNT_REM_9, 0) / QTE_VTE) < -50) AND (-COALESCE(MNT_REM_9, 0) / MNT_NET_BO) < -0.1) OR (MNT_MRG < 0 AND COALESCE(MNT_REM_9, 0) <> 0)), 1, 0) as TOP_REM_COM_9, 
	IF(MNT_NET_BO <> 0 AND -COALESCE(MNT_REM_13, 0) / MNT_NET_BO < -0.15, 1 , 0) as TOP_REM_COM_13,
	IF(COALESCE(MNT_REM_7, 0) <> 0 OR COALESCE(MNT_REM_8, 0) <> 0 OR COALESCE(MNT_REM_9, 0) <> 0 OR COALESCE(MNT_REM_13, 0) <> 0, 1, 0) as TOP_REM_CAJ_7_8_9_13,
	IF(COALESCE(MNT_REM_7, 0) <> 0 OR COALESCE(MNT_REM_8, 0) <> 0 OR COALESCE(MNT_REM_9, 0) <> 0 OR COALESCE(MNT_REM_10, 0) <> 0 OR COALESCE(MNT_REM_11, 0) <> 0 OR COALESCE(MNT_REM_12, 0) <> 0 OR COALESCE(MNT_REM_13, 0) <> 0, 1, 0) as TOP_REM_CAJ_TOT, 
	COALESCE(MNT_REM_7, 0) + COALESCE(MNT_REM_8, 0) + COALESCE(MNT_REM_9, 0) + COALESCE(MNT_REM_10, 0) + COALESCE(MNT_REM_11, 0) + COALESCE(MNT_REM_12, 0) + COALESCE(MNT_REM_13, 0) as MNT_REM_TOT
FROM 
	step4
), 
step6 AS (
SELECT 
	*, 
	IF((MNT_REM_TOT <> 0 AND COALESCE(PRX_VTE_SPE, 0) - COALESCE(PRX_VTE_STD, 0) < 0), 1, 0) as TOP_DTO_COM,
	IF((MNT_REM_TOT <> 0 AND COALESCE(PRX_VTE_SPE, 0) - COALESCE(PRX_VTE_STD, 0) < 0) AND (TOP_REM_10 > 0 OR TOP_REM_11 > 0 OR TOP_REM_COM_7 > 0 OR TOP_REM_COM_8 > 0 OR TOP_REM_COM_9 > 0 OR TOP_REM_COM_13 > 0), 1, 0) as TOP_DTO_COM_ALERT,
	IF((NUM_MAT = 0 AND MNT_REM_TOT <> 0), 1, 0) as TOP_DTO_CAJ,
	IF((NUM_MAT = 0 AND MNT_REM_TOT <> 0) AND (TOP_REM_10 > 0 OR TOP_REM_11 > 0 OR TOP_REM_CAJ_7_8_9_13 > 0), 1, 0) as TOP_DTO_CAJ_ALERT
FROM 
	step5
)
SELECT
	DAT_VTE AS DATE_SALES, 
	COD_STORE,
	COD_SECTOR, 
	art.NUM_SECTION AS NUM_RAY, 
	step6.NUM_ART, 
	DESC_ART AS LIB_ART, 
	QTE_VTE AS QTY_SALES, 
	PRX_VTE_STD AS PVS, 
	-MNT_REM_3 AS MNT_DTO_3, 
	-MNT_REM_4 AS MNT_DTO_4, 
	-MNT_REM_5 AS MNT_DTO_5, 
	SAFE_DIVIDE(MNT_NET_BO, QTE_VTE) AS PVP_BO, 
	-MNT_REM_7 AS MNT_DTO_7, 
	-MNT_REM_8 AS MNT_DTO_8, 
	-MNT_REM_9 AS MNT_DTO_9, 
	-MNT_REM_10 AS MNT_DTO_10, 
	-MNT_REM_11 AS MNT_DTO_11, 
	-MNT_REM_12 AS MNT_DTO_12, 
	-MNT_REM_13 AS MNT_DTO_13,
	-(MNT_REM_7 + MNT_REM_8 + MNT_REM_9 + MNT_REM_10 + MNT_REM_11 + MNT_REM_12 + MNT_REM_13) AS MNT_DTO_TOT,
	SAFE_DIVIDE(MNT_NET, QTE_VTE) AS PVP, 
	num_mat AS LDAP, 
	NUM_TIC
FROM 
	step6
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = step6.NUM_ETT) 
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = step6.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
WHERE 
	TOP_DTO_COM = 1 
	AND step6.NUM_ETT = 2 -- BORRAR
ORDER BY 
	MNT_REM_TOT DESC, 
	QTE_VTE, 
	SAFE_DIVIDE(MNT_NET_BO, QTE_VTE), 
	COD_STORE
; 
	', 
    'TABLE'
);
