DELETE FROM task_sql WHERE task_id IN (4);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    4, 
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
    4, 
    'TB_SPLIT', 
    '--DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
DECLARE v_date DATE DEFAULT DATE(''2023-05-20'');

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
    4, 
    'TB_REPORT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
vte AS (
SELECT
	ligcai.DAT_VTE AS FECHA,
	ligcai.NUM_ETT AS ALMACEN, 
	ligcai.HEU_TIC AS HORA, 
	ligcai.NUM_TIC AS TICKET,
	ligcai.NUM_HOT AS CAJERA, 
	ligcai.NUM_CAI AS CAJA, 
	dis.COD_EMPLOYEE AS LDAP, 
	dis.DESC_EMPLOYEE AS NOMBRE, 
	ligcai.NUM_ART AS NUM_ARTICULO, 
	SUM(QTE_ART) AS UNIDADES_VENDIDAS, 
	MAX(PRX_VTEMAG) AS PVP, 
	SUM(MNT_TTCDEVBU) AS CVCI, 
	MAX(COD_EANART) AS COD_EAN
FROM 
	`dfdp-teradata6y.SalesBmes.TF018_VTE_LIGTICCAI` LIGCAI
	INNER JOIN `lz-bmes-dev-bigdata-esbm.DataStudioBmes.TF018_EMP_STORE_TICKET_DISCOUNT_DAY` AS dis ON (
		dis.DATE_SALE = LIGCAI.DAT_VTE AND 
		dis.NUM_STORE = LIGCAI.NUM_ETT AND 
		dis.NUM_CHECKOUT = LIGCAI.NUM_CAI AND 
		dis.NUM_TICKET = LIGCAI.NUM_TIC
	)
	INNER JOIN `dfdp-teradata6y.SalesBmes.TD018_VTE_TRN` as TRN ON (
        ligcai.NUM_BU = TRN.NUM_BU AND 
        ligcai.NUM_TYPTRN = TRN.NUM_TYPTRN AND 
        TRN.COD_TYPVTE <> 0
    )	
WHERE 
	DAT_VTE = v_date
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9
), 
rem AS (
SELECT
	REMCAI.DAT_VTE AS FECHA, 
	REMCAI.NUM_ETT AS ALMACEN, 
	REMCAI.HEU_TIC AS HORA, 
	REMCAI.NUM_TIC AS TICKET, 
	REMCAI.NUM_HOT AS CAJERA, 
	REMCAI.NUM_CAI AS CAJA, 
	dis.COD_EMPLOYEE AS LDAP, 
	dis.DESC_EMPLOYEE AS NOMBRE, 
	REMCAI.NUM_ART AS NUM_ARTICULO, 
    sum(CASE WHEN remcai.NUM_REM = 11 THEN remcai.MNT_REM ELSE 0 END) as DESCUENTO_COLABORADOR, 
    sum(CASE WHEN remcai.NUM_REM in (5, 7, 9, 13) THEN remcai.MNT_REM ELSE 0 END) as DESCUENTO_OTROS, 
    sum(CASE WHEN remcai.NUM_REM NOT in (11, 5, 7, 9, 13) THEN remcai.MNT_REM ELSE 0 END) as DESCUENTO_NO_USADO 
FROM 
	`dfdp-teradata6y.SalesBmes.TF018_VTE_REMTICCAI` REMCAI
	INNER JOIN `lz-bmes-dev-bigdata-esbm.DataStudioBmes.TF018_EMP_STORE_TICKET_DISCOUNT_DAY` AS dis ON (
		dis.DATE_SALE = REMCAI.DAT_VTE AND 
		dis.NUM_STORE = REMCAI.NUM_ETT AND 
		dis.NUM_CHECKOUT = REMCAI.NUM_CAI AND 
		dis.NUM_TICKET = REMCAI.NUM_TIC
	)
	INNER JOIN `dfdp-teradata6y.SalesBmes.TD018_VTE_TRN` as TRN ON (
        REMCAI.NUM_BU = TRN.NUM_BU AND 
        REMCAI.NUM_TYPTRN = TRN.NUM_TYPTRN AND 
        TRN.COD_TYPVTE <> 0
    )	
WHERE 
	DAT_VTE = v_date
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9
) 
SELECT 
	FECHA AS DATE_SALES, 
	COD_STORE, 
	COD_SECTOR, 
	CONCAT(LEFT(FORMAT("%06d", HORA), 2), '':'', SUBSTR(FORMAT("%06d", HORA), 3, 2), '':'', RIGHT(FORMAT("%06d", HORA), 2)) AS TIME_SALES, 
	TICKET AS NUM_TKT, 
	CAJERA AS NUM_CASHIER,  
	CAJA AS NUM_CASH, 
	LDAP, 
	NOMBRE AS DESC_EMPLOYEE,
	NUM_ARTICULO AS NUM_ART,
	art.DESC_ART,
	art.NUM_SECTION, 
	SUM(UNIDADES_VENDIDAS) AS QTY_SALES, 
	MAX(PVP) AS PRICE_SALES, 
    SUM(DESCUENTO_COLABORADOR) AS DISCOUNT_EMPLOYEE, 
    SUM(DESCUENTO_OTROS) AS DISCOUNT_OTHER, 
    SUM(DESCUENTO_NO_USADO) AS DISCOUNT_NOT_USED, 
	SUM(CVCI) AS AMOUNT_SALES_TAX, 
	MAX(COD_EAN) AS COD_EAN
FROM 
	((
		SELECT 
			FECHA, 
			ALMACEN, 
			HORA, 
			TICKET, 
			CAJERA, 
			CAJA, 
			LDAP, 
			NOMBRE, 
			NUM_ARTICULO, 
			UNIDADES_VENDIDAS, 
			PVP, 
		    0 as DESCUENTO_COLABORADOR, 
		    0 as DESCUENTO_OTROS, 
		    0 as DESCUENTO_NO_USADO,
			CVCI, 
			COD_EAN
		FROM 
			vte
	) UNION ALL (
		SELECT 
			FECHA, 
			ALMACEN, 
			HORA, 
			TICKET, 
			CAJERA, 
			CAJA, 
			LDAP, 
			NOMBRE, 
			NUM_ARTICULO, 
			0 AS UNIDADES_VENDIDAS, 
			0 AS PVP, 
		    DESCUENTO_COLABORADOR, 
		    DESCUENTO_OTROS, 
		    DESCUENTO_NO_USADO,
			0 AS CVCI, 
			0 AS COD_EAN
		FROM 
			rem	
	)) AS t	
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = t.ALMACEN)
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = t.NUM_ARTICULO)
	LEFT JOIN `lz-bmes-prod-bigdata-esbm`.DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12
ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11
; 
', 
    'TABLE'
);
