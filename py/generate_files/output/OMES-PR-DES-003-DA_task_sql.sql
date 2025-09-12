DELETE FROM task_sql WHERE task_id IN (2026);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2026, 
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
    2026, 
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
    2026, 
    'TB_TOTAL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
prx_std as (
select distinct  
	pvm.num_ett, 
	pvm.num_art, 
	pvm.dat_debapp, 
	COALESCE(DATE_ADD(LEAD(pvm.dat_debapp) OVER (PARTITION BY pvm.num_ett, pvm.num_art ORDER BY pvm.num_ett, pvm.num_art, pvm.dat_debapp asc), INTERVAL -1 DAY), date(''9999-12-31'')) as dat_finapp, 
	COALESCE(LEAD(0) OVER (PARTITION BY pvm.num_ett, pvm.num_art ORDER BY pvm.num_ett, pvm.num_art, pvm.dat_debapp asc), 1) as top_last, 
	pv.prx_vte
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
	pvm.dat_debapp,
	pvm.dat_finapp, 
	COALESCE(LEAD(0) OVER (PARTITION BY pvm.num_ett, pvm.num_art ORDER BY pvm.num_ett, pvm.num_art, pvm.dat_debapp asc), 1) as top_last, 
	pv.prx_vte as prx_vte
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
discount AS (
SELECT
	dat_vte, 
	num_ett, 
	num_cai, 
	num_tic,
	num_art, 
	COALESCE(sum(IF(num_rem = 7, mnt_rem, NULL)), 0) AS MNT_REM_07,
	COALESCE(sum(IF(num_rem = 9, mnt_rem, NULL)), 0) AS MNT_REM_09,
	COALESCE(sum(IF(num_rem = 10, mnt_rem, NULL)), 0) AS MNT_REM_10,
	COALESCE(sum(IF(num_rem = 13, mnt_rem, NULL)), 0) AS MNT_REM_13
FROM 
	`dfdp-teradata6y`.SalesBmes.TF018_VTE_REMTICCAI AS REM
	INNER JOIN `dfdp-teradata6y`.SalesBmes.TD018_VTE_TRN AS TRN ON (TRN.NUM_TYPTRN = REM.NUM_TYPTRN)
WHERE 
	TRN.COD_TYPVTE <> 0 AND
	NUM_REM IN (7, 9, 10, 13) AND 
	--DAT_VTE = v_date 
	DAT_VTE BETWEEN DATE_ADD(v_date, INTERVAL -6 DAY) and v_date 
GROUP BY 1, 2, 3, 4, 5
HAVING (MNT_REM_07 + MNT_REM_09 + MNT_REM_10 + MNT_REM_13) < 0
), 
client as (
SELECT DISTINCT 
	UPPER(TRIM(F.COD_IDCLI)) AS NUM_DOCUMENT,
	LC.NUM_BU,
	LC.NUM_ETT,
	LC.NUM_CAI,
	LC.NUM_TIC,
	LC.DAT_VTE,
	LC.NUM_FACT
FROM 

	`dfdp-teradata6y.SalesBmes.TF018_VTE_IDFISCFACTCLI` F
    INNER JOIN `dfdp-teradata6y.SalesBmes.TF018_VTE_LIETICAIFACTCL` LC  ON (
        LC.NUM_BU=F.NUM_BU AND 
        LC.NUM_CAIFACT=F.NUM_CAIFACT AND
        LC.NUM_ETT = F.NUM_ETT AND     
        LC.NUM_FACT=F.NUM_FACT AND
        LC.DAT_FACT=F.DAT_FACT
    )        
WHERE 
	--LC.DAT_VTE = v_date 
	LC.DAT_VTE BETWEEN DATE_ADD(v_date, INTERVAL -6 DAY) and v_date
),
step1 AS (
SELECT
	LC.NUM_DOCUMENT,
	L.dat_vte as DATE_SALES,
	L.num_ett as NUM_STORE,
	st.COD_STORE,
	st.DESC_STORE, 
	art.NUM_SECTION, 
	L.num_hot AS NUM_CASHIER, 
	L.num_art as NUM_ART, 
	art.DESC_ART, 
	COALESCE(coalesce(spe_act.prx_vte, std_act.prx_vte), 0) AS PRICE_BO,
	L.num_cai as NUM_CASH, 
	L.num_tic as NUM_TICKET, 
	LC.NUM_FACT AS NUM_INVOICE, 
	SUM(QTE_ART) as QTY_SALES,
	SUM(MNT_TTCDEVBU) AS AMOUNT_SALES_TAX,  
	SUM(MNT_HT) AS AMOUNT_SALES_NOTAX, 
	MAX(MNT_REM_07) AS AMOUNT_DISCOUNT_07,
	MAX(MNT_REM_09) AS AMOUNT_DISCOUNT_09,
	MAX(MNT_REM_10) AS AMOUNT_DISCOUNT_10,
	MAX(MNT_REM_13) AS AMOUNT_DISCOUNT_13
FROM  
	`dfdp-teradata6y.SalesBmes.TF018_VTE_LIGTICCAI` L
    LEFT JOIN client LC ON (
        L.NUM_BU = LC.NUM_BU AND 
        L.NUM_ETT = LC.NUM_ETT AND         
        L.NUM_CAI = LC.NUM_CAI AND 
        L.NUM_TIC = LC.NUM_TIC AND 
        L.DAT_VTE = LC.DAT_VTE 
    )
    INNER JOIN `dfdp-teradata6y`.SalesBmes.TD018_VTE_TRN AS TRN ON (TRN.NUM_TYPTRN = L.NUM_TYPTRN AND TRN.COD_TYPVTE <> 0)
    INNER JOIN discount AS REM ON (
		rem.dat_vte = l.DAT_VTE AND  
		rem.num_ett = l.NUM_ETT AND  
		rem.num_cai = l.NUM_CAI AND 
		rem.num_tic = l.NUM_TIC AND 
		rem.num_art = l.NUM_ART 		
    )
    INNER JOIN DictionaryBmes.VD018_DICC_STORE AS st ON (st.num_store = l.num_ett)
    INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = l.num_art)
	LEFT JOIN prx_std AS std_act ON (std_act.num_ett = l.num_ett AND std_act.num_art = l.num_art AND l.dat_vte BETWEEN std_act.dat_debapp AND std_act.dat_finapp)
    LEFT JOIN prx_spe AS spe_act ON (spe_act.num_ett = l.num_ett AND spe_act.num_art = l.num_art AND l.dat_vte BETWEEN spe_act.dat_debapp AND spe_act.dat_finapp)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13
)
SELECT 
	*, 
	SAFE_DIVIDE(AMOUNT_SALES_TAX, QTY_SALES) AS PRICE_PVP, 
	AMOUNT_DISCOUNT_07 + AMOUNT_DISCOUNT_09 + AMOUNT_DISCOUNT_10 + AMOUNT_DISCOUNT_13 AS AMOUNT_DISCOUNT_TOTAL,
	SAFE_DIVIDE(AMOUNT_DISCOUNT_07 + AMOUNT_DISCOUNT_09 + AMOUNT_DISCOUNT_10 + AMOUNT_DISCOUNT_13, PRICE_BO * QTY_SALES) AS PCT_DISCOUNT_TOTAL
FROM 
	step1
ORDER BY 
	NUM_SECTION, 
	AMOUNT_DISCOUNT_TOTAL
; 
', 
    'TABLE'
);
