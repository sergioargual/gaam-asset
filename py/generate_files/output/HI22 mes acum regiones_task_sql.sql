DELETE FROM task_sql WHERE task_id IN (2019);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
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
    2019, 
    'DATE_MONTH_END', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
SELECT 
  CONCAT(
    CASE FORMAT_DATE("%B", DATE(v_date))
      WHEN "January" THEN "enero"
      WHEN "February" THEN "febrero"
      WHEN "March" THEN "marzo"
      WHEN "April" THEN "abril"
      WHEN "May" THEN "mayo"
      WHEN "June" THEN "junio"
      WHEN "July" THEN "julio"
      WHEN "August" THEN "agosto"
      WHEN "September" THEN "septiembre"
      WHEN "October" THEN "octubre"
      WHEN "November" THEN "noviembre"
      WHEN "December" THEN "diciembre"
    END,
    " ",
    FORMAT_DATE("%Y", DATE(v_date))
  ) AS DATE_MONTH_END', 
    'SCALAR'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'DATE_YEAR_START', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
SELECT 
  CONCAT(
    CASE FORMAT_DATE("%B", DATE_TRUNC(DATE(v_date), YEAR))
      WHEN "January" THEN "enero"
      WHEN "February" THEN "febrero"
      WHEN "March" THEN "marzo"
      WHEN "April" THEN "abril"
      WHEN "May" THEN "mayo"
      WHEN "June" THEN "junio"
      WHEN "July" THEN "julio"
      WHEN "August" THEN "agosto"
      WHEN "September" THEN "septiembre"
      WHEN "October" THEN "octubre"
      WHEN "November" THEN "noviembre"
      WHEN "December" THEN "diciembre"
    END,
    " ",
    FORMAT_DATE("%Y", DATE(v_date))
  ) AS DATE_YEAR_START', 
    'SCALAR'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_PAGE', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

 SELECT 
	t.NUM_SECTION,
	section.DESC_SECTION
FROM 
	`lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` as t
INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` section ON (t.NUM_SECTION = section.NUM_SECTION)
WHERE
	DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
GROUP BY 1, 2
ORDER BY 1, 2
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
    2019, 
    'TB_REGION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), cli_reg as (
	  SELECT
    reg.DESC_REGION,
    SUM(QTY_CLIENT) as QTY_CLIENT,
		SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_STORE_SE,
		SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_STORE_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)

  GROUP BY 1
  ORDER BY 1
), datos_reg as (
  SELECT 
	reg.DESC_REGION,
	cli_reg.QTY_CLIENT,
	cli_reg.QTY_CLIENT_PY2,
  cli_reg.QTY_CLIENT_STORE_SE,
	cli_reg.QTY_CLIENT_STORE_SE_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_reg.QTY_CLIENT) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION)
GROUP BY 1, 2, 3, 4, 5
ORDER BY 1, 2, 3
), obj_reg as (
	SELECT
		DESC_REGION,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (sec.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	GROUP BY 1
), datos_mes as(
  SELECT 
  ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(MNT_STK) AS MNT_STK,

FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), MONTH) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
)
SELECT 
	reg.DESC_REGION,
  datos_reg.PRG_MNT_NET_REG_SE2,
  datos_reg.MNT_CART_REG,
  datos_reg.PCT_MRG_REG,
	datos_reg.QTY_CLIENT,
  datos_reg.NUM_DAYS_STK_REG,
	datos_reg.QTY_CLIENT_PY2,
  MNT_NET_OBJ,
  datos_reg.QTY_CLIENT_STORE_SE,
  datos_reg.QTY_CLIENT_STORE_SE_PY2,
	SAFE_DIVIDE(SUM(datos.MNT_NET) -(MNT_NET_OBJ), (MNT_NET_OBJ)) * 100 AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
  SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(datos_reg.QTY_CLIENT_STORE_SE - datos_reg.QTY_CLIENT_STORE_SE_PY2, datos_reg.QTY_CLIENT_STORE_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), datos_reg.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), datos_reg.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), datos_reg.QTY_CLIENT_STORE_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), datos_reg.QTY_CLIENT_STORE_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (datos_reg.QTY_CLIENT_STORE_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  INNER JOIN datos_reg ON (reg.DESC_REGION = datos_reg.DESC_REGION)
	INNER JOIN obj_reg ON (obj_reg.DESC_REGION = reg.DESC_REGION )
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
ORDER BY 1', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_REGION_SECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), data_section as (
  SELECT
    NUM_STORE,
		DATE_BASE,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE`
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2
), cli_reg as (
	  SELECT
    t.NUM_SECTION,
    reg.DESC_REGION,
    SUM(QTY_CLIENT) as QTY_CLIENT,
		SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_SECTION_SE,
		SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_SECTION_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2
  ORDER BY 1, 2
), datos_reg as (
  SELECT 
  cli_reg.NUM_SECTION,
	reg.DESC_REGION,
	cli_reg.QTY_CLIENT,
	cli_reg.QTY_CLIENT_PY2,
  cli_reg.QTY_CLIENT_SECTION_SE,
	cli_reg.QTY_CLIENT_SECTION_SE_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_reg.QTY_CLIENT) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION AND cli_reg.NUM_SECTION = datos.NUM_SECTION)
GROUP BY 1, 2, 3, 4, 5, 6
ORDER BY 1, 2, 3, 4
), obj_reg as (
	SELECT
		DESC_REGION,
    NUM_SECTION,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (sec.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	GROUP BY 1, 2
), mnt_net_reg as(
    SELECT 
    reg.DESC_REGION,
    SUM(datos.MNT_NET) as MNT_NET_REGION
  FROM 
    datos_ett,
    datos_ssec
    INNER JOIN datos ON (
      datos.num_STORE = datos_ett.NUM_STORE AND 
      datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
      datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
    )
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  GROUP BY 1
  ORDER BY 1, 2
)
SELECT 
	datos.NUM_SECTION,
  section.DESC_SECTION,
	reg.DESC_REGION,
  datos_reg.MNT_CART_REG,
  datos_reg.PCT_MRG_REG,
	datos_reg.QTY_CLIENT,
  datos_reg.NUM_DAYS_STK_REG,
	datos_reg.QTY_CLIENT_PY2,
  mnt_net_reg.MNT_NET_REGION, 
MNT_NET_OBJ,
datos_reg.QTY_CLIENT_SECTION_SE,
datos_reg.QTY_CLIENT_SECTION_SE_PY2,
SAFE_DIVIDE(SUM(datos.MNT_NET) -(MNT_NET_OBJ), (MNT_NET_OBJ)) * 100 AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(datos_reg.QTY_CLIENT_SECTION_SE - datos_reg.QTY_CLIENT_SECTION_SE_PY2, datos_reg.QTY_CLIENT_SECTION_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), datos_reg.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), datos_reg.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), datos_reg.QTY_CLIENT_SECTION_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), datos_reg.QTY_CLIENT_SECTION_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (datos_reg.QTY_CLIENT_SECTION_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), mnt_net_reg.MNT_NET_REGION) * 100 AS SHARE_NET
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  INNER JOIN datos_reg ON (reg.DESC_REGION = datos_reg.DESC_REGION AND datos.NUM_SECTION = datos_reg.NUM_SECTION)
	INNER JOIN obj_reg ON (obj_reg.DESC_REGION = reg.DESC_REGION AND obj_reg.NUM_SECTION = datos.NUM_SECTION)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` section ON (datos.NUM_SECTION = section.NUM_SECTION)
  INNER JOIN mnt_net_reg ON (mnt_net_reg.DESC_REGION = reg.DESC_REGION)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12
ORDER BY 1, 2, 3 ASC', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_REGION_SUBSECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), data_subsection as (
  SELECT
    sub.NUM_STORE,
    sub.NUM_SECTION,
    sub.NUM_SUBSECTION,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` sub
	WHERE sub.DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2, 3
), cli_reg as (
	  SELECT
    t.NUM_SECTION,
    t.NUM_SUBSECTION,
    reg.DESC_REGION,
    SUM(QTY_CLIENT) as QTY_CLIENT,
		SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_SE,
    SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2, 3
  ORDER BY 1, 2
), datos_reg as (
  SELECT 
  cli_reg.NUM_SECTION,
  cli_reg.NUM_SUBSECTION,
	reg.DESC_REGION,
	cli_reg.QTY_CLIENT,
	cli_reg.QTY_CLIENT_PY2,
  cli_reg.QTY_CLIENT_SE,
  cli_reg.QTY_CLIENT_SE_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_reg.QTY_CLIENT) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION AND cli_reg.NUM_SECTION = datos.NUM_SECTION AND cli_reg.NUM_SUBSECTION = datos.NUM_SUBSECTION)
GROUP BY 1, 2, 3, 4, 5, 6, 7
ORDER BY 1, 2, 3, 4
), obj_reg as (
	SELECT
		DESC_REGION,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (sec.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	GROUP BY 1
), mnt_net_reg as(
    SELECT 
    reg.DESC_REGION,
    datos.NUM_SECTION,
    SUM(datos.MNT_NET) as MNT_NET_REGION
  FROM 
    datos_ett,
    datos_ssec
    INNER JOIN datos ON (
      datos.num_STORE = datos_ett.NUM_STORE AND 
      datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
      datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
    )
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  GROUP BY 1, 2
  ORDER BY 1, 2
)
SELECT 
	datos.NUM_SECTION,
  section.DESC_SECTION,
  datos.NUM_SUBSECTION,
  sub.DESC_SUBSECTION,  
	reg.DESC_REGION,
  datos_reg.MNT_CART_REG,
  datos_reg.PCT_MRG_REG,
	datos_reg.QTY_CLIENT,
  datos_reg.NUM_DAYS_STK_REG,
	datos_reg.QTY_CLIENT_PY2,
  mnt_net_reg.MNT_NET_REGION,
  datos_reg.QTY_CLIENT_SE,
datos_reg.QTY_CLIENT_SE_PY2,
	NULL AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
  SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(datos_reg.QTY_CLIENT_SE - datos_reg.QTY_CLIENT_SE_PY2, datos_reg.QTY_CLIENT_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), datos_reg.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), datos_reg.QTY_CLIENT) AS MNT_CART,
  SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), datos_reg.QTY_CLIENT_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), datos_reg.QTY_CLIENT_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (datos_reg.QTY_CLIENT_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2,
	SAFE_DIVIDE(SUM(datos.MNT_NET), mnt_net_reg.MNT_NET_REGION) * 100 AS SHARE_NET
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	LEFT JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  LEFT JOIN datos_reg ON (reg.DESC_REGION = datos_reg.DESC_REGION AND datos.NUM_SECTION = datos_reg.NUM_SECTION AND datos_reg.NUM_SUBSECTION = datos.NUM_SUBSECTION)
	LEFT JOIN obj_reg ON (obj_reg.DESC_REGION = reg.DESC_REGION )
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` section ON (datos.NUM_SECTION = section.NUM_SECTION)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SUBSECTION` sub ON (sub.NUM_SECTION = datos.NUM_SECTION AND sub.NUM_SUBSECTION = datos.NUM_SUBSECTION)
  LEFT JOIN data_subsection ON (data_subsection.NUM_STORE = datos.NUM_STORE AND data_subsection.NUM_SECTION = datos.NUM_SECTION AND data_subsection.NUM_SUBSECTION = datos.NUM_SUBSECTION)
LEFT JOIN mnt_net_reg ON (mnt_net_reg.DESC_REGION = reg.DESC_REGION AND mnt_net_reg.NUM_SECTION = datos.NUM_SECTION)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13
ORDER BY 1, 2, 3, 4, 5', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_STORE', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), data_store as (
  SELECT
    NUM_STORE,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_STORE_SE, 
		SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_STORE_SE_PY2,
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE`
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1
), obj_sto as (
	SELECT
		NUM_STORE,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION`
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	GROUP BY 1
)
SELECT 
	reg.DESC_REGION,
	datos.NUM_STORE,
  store.DESC_STORE,
  MNT_NET_OBJ,
	data_store.QTY_CLIENT,
	data_store.QTY_CLIENT_PY2,
  data_store.QTY_CLIENT_STORE_SE,
  data_store.QTY_CLIENT_STORE_SE_PY2,
	SAFE_DIVIDE(SUM(datos.MNT_NET) -(MNT_NET_OBJ), (MNT_NET_OBJ)) * 100 AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
  SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
	SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2, 
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
	CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
  SAFE_DIVIDE(data_store.QTY_CLIENT_STORE_SE - data_store.QTY_CLIENT_STORE_SE_PY2, data_store.QTY_CLIENT_STORE_SE_PY2) * 100 AS PRG_CLIENT_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), data_store.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
  SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), data_store.QTY_CLIENT) AS MNT_CART,
  SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), data_store.QTY_CLIENT_STORE_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), data_store.QTY_CLIENT_STORE_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (data_store.QTY_CLIENT_STORE_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
	SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  INNER JOIN data_store ON (data_store.NUM_STORE = datos.NUM_STORE)
	INNER JOIN obj_sto ON (obj_sto.NUM_STORE = datos.NUM_STORE )
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
ORDER BY MNT_NET DESC', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_STORE_SECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");


WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), data_section as (
  SELECT
    sec.NUM_STORE,
    sec.NUM_SECTION,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
      SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_SECTION_SE, 
		SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SECTION_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec
	WHERE sec.DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2
), cli_reg as (
	  SELECT
    reg.DESC_REGION,
    SUM(QTY_CLIENT) as QTY_CLIENT
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)

  GROUP BY 1
  ORDER BY 1
), datos_reg as (
  SELECT 
	reg.DESC_REGION,
	cli_reg.QTY_CLIENT,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_reg.QTY_CLIENT) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION)
GROUP BY 1, 2
ORDER BY 1, 2, 3
), obj_sto as (
	SELECT
    NUM_STORE,
		NUM_SECTION,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION`
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	GROUP BY 1, 2
), mnt_net_store as(
    SELECT 
    store.NUM_STORE,
    SUM(datos.MNT_NET) as MNT_NET_STORE
  FROM 
    datos_ett,
    datos_ssec
    INNER JOIN datos ON (
      datos.num_STORE = datos_ett.NUM_STORE AND 
      datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
      datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
    )
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
    INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION)
  GROUP BY 1
  ORDER BY 1, 2
)
SELECT 
	datos.NUM_SECTION,
  sec.DESC_SECTION,
	datos.NUM_STORE,
  store.DESC_STORE,
	data_section.QTY_CLIENT,
	data_section.QTY_CLIENT_PY2,
  mnt_net_store.MNT_NET_STORE,
MNT_NET_OBJ,
data_section.QTY_CLIENT_SECTION_SE,
data_section.QTY_CLIENT_SECTION_SE_PY2,
SAFE_DIVIDE(SUM(datos.MNT_NET) -(MNT_NET_OBJ), (MNT_NET_OBJ)) * 100 AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(data_section.QTY_CLIENT_SECTION_SE - data_section.QTY_CLIENT_SECTION_SE_PY2, data_section.QTY_CLIENT_SECTION_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), data_section.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), data_section.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), data_section.QTY_CLIENT_SECTION_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), data_section.QTY_CLIENT_SECTION_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (data_section.QTY_CLIENT_SECTION_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), mnt_net_store.MNT_NET_STORE) * 100 AS SHARE_NET
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` sec ON (sec.NUM_SECTION = datos.NUM_SECTION)
  INNER JOIN data_section ON (data_section.NUM_STORE = datos.NUM_STORE AND data_section.NUM_SECTION = datos.NUM_SECTION)
	INNER JOIN obj_sto ON (obj_sto.NUM_SECTION = datos.NUM_SECTION AND obj_sto.NUM_STORE = datos.NUM_STORE)
  INNER JOIN mnt_net_store ON (mnt_net_store.NUM_STORE = datos.NUM_STORE )
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
ORDER BY 1, 2 ASC, MNT_NET DESC', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_STORE_SUBSECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");


WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), data_subsection as (
  SELECT
    sub.NUM_STORE,
    sub.NUM_SECTION,
    sub.NUM_SUBSECTION,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_SUSBSECTION_SE,
		SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_SUSBSECTION_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` sub
	WHERE sub.DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2, 3
), cli_reg as (
	  SELECT
    reg.DESC_REGION,
    SUM(QTY_CLIENT) as QTY_CLIENT
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)

  GROUP BY 1
  ORDER BY 1
), datos_reg as (
  SELECT 
	reg.DESC_REGION,
	cli_reg.QTY_CLIENT,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_reg.QTY_CLIENT) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
	INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION)
GROUP BY 1, 2
ORDER BY 1, 2, 3
), obj_sto as (
	SELECT
    t.NUM_STORE,
    t.NUM_SECTION,
		NUM_SUBSECTION,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION`t
  INNER JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` sub ON (sub.NUM_SECTION = t.NUM_SECTION AND sub.NUM_STORE = t.NUM_STORE)
	WHERE t.DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	GROUP BY 1,2, 3
), mnt_net_store_section as(
  SELECT
    store.NUM_STORE,
    datos.NUM_SECTION,
    SUM(datos.MNT_NET) as MNT_NET_STORE
  FROM 
    datos_ett,
    datos_ssec
    INNER JOIN datos ON (
      datos.num_STORE = datos_ett.NUM_STORE AND 
      datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
      datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
    )
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
    INNER JOIN cli_reg ON(reg.DESC_REGION = cli_reg.DESC_REGION)
  GROUP BY 1, 2
  ORDER BY 1, 2
)
SELECT 
	datos.NUM_SECTION,
  sec.DESC_SECTION,
  datos.NUM_SUBSECTION,
  sub.DESC_SUBSECTION,
	datos.NUM_STORE,
  store.DESC_STORE,
	data_subsection.QTY_CLIENT,
	data_subsection.QTY_CLIENT_PY2,
   mnt_net_store_section.MNT_NET_STORE,
MNT_NET_OBJ,
data_subsection.QTY_CLIENT_SUSBSECTION_SE,
data_subsection.QTY_CLIENT_SUSBSECTION_SE_PY2,
NULL AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(data_subsection.QTY_CLIENT_SUSBSECTION_SE - data_subsection.QTY_CLIENT_SUSBSECTION_SE_PY2, data_subsection.QTY_CLIENT_SUSBSECTION_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), data_subsection.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), data_subsection.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), data_subsection.QTY_CLIENT_SUSBSECTION_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), data_subsection.QTY_CLIENT_SUSBSECTION_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (data_subsection.QTY_CLIENT_SUSBSECTION_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), mnt_net_store_section.MNT_NET_STORE) * 100 AS SHARE_NET
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  LEFT JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` sec ON (sec.NUM_SECTION = datos.NUM_SECTION)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SUBSECTION` sub ON (sub.NUM_SECTION = datos.NUM_SECTION AND sub.NUM_SUBSECTION = datos.NUM_SUBSECTION)
  LEFT JOIN data_subsection ON (data_subsection.NUM_STORE = datos.NUM_STORE AND data_subsection.NUM_SECTION = datos.NUM_SECTION AND data_subsection.NUM_SUBSECTION = datos.NUM_SUBSECTION)
	LEFT JOIN obj_sto ON (obj_sto.NUM_STORE = datos.NUM_STORE AND obj_sto.NUM_SECTION = datos.NUM_SECTION and obj_sto.NUM_SUBSECTION = datos.NUM_SUBSECTION)
  LEFT JOIN mnt_net_store_section ON (mnt_net_store_section.NUM_STORE = datos.NUM_STORE AND mnt_net_store_section.NUM_SECTION = datos.NUM_SECTION)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12
ORDER BY 1, 2, 3, 4 ASC, MNT_NET DESC', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_SUBSECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

 SELECT 
	t.NUM_SECTION,
	section.DESC_SECTION,
  sub.NUM_SUBSECTION,
  sub.DESC_SUBSECTION
FROM 
	`lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t
INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` section ON (t.NUM_SECTION = section.NUM_SECTION)
INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SUBSECTION` sub ON (t.NUM_SUBSECTION = sub.NUM_SUBSECTION AND t.NUM_SECTION = sub.NUM_SECTION)
WHERE
	DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
GROUP BY 1, 2, 3, 4
ORDER BY 1, 2, 3, 4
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
    2019, 
    'TB_TOTAL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), cli_tot as (
	SELECT
    SUM(QTY_CLIENT) as QTY_CLIENT,
		SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_STORE_SE,
		SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_STORE_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
),
datos_tot as (
  SELECT 
  SUM(QTY_CLIENT) as QTY_CLIENT,
	SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), SUM(QTY_CLIENT)) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
ORDER BY 1, 2, 3
), obj_tot as (
	SELECT
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec

	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)

)
SELECT 
	cli_tot.QTY_CLIENT,
	cli_tot.QTY_CLIENT_PY2,
  MNT_NET_OBJ,
  QTY_CLIENT_STORE_SE,
  QTY_CLIENT_STORE_SE_PY2,
SAFE_DIVIDE(SUM(datos.MNT_NET) -((MNT_NET_OBJ)), ((MNT_NET_OBJ))) * 100 AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2, 
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(cli_tot.QTY_CLIENT_STORE_SE - cli_tot.QTY_CLIENT_STORE_SE_PY2, cli_tot.QTY_CLIENT_STORE_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), cli_tot.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_tot.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), cli_tot.QTY_CLIENT_STORE_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), cli_tot.QTY_CLIENT_STORE_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (cli_tot.QTY_CLIENT_STORE_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2
FROM 
	datos_ett,
	datos_ssec,
  obj_tot,
  cli_tot,
  datos_tot
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
GROUP BY 1, 2, 3, 4, 5
ORDER BY MNT_NET DESC', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_TOTAL_SECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");


WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), datos_total as (
  SELECT
    NUM_STORE,
		DATE_BASE,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE`
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2
), cli_tot as (
	SELECT
    NUM_SECTION,
    SUM(QTY_CLIENT) as QTY_CLIENT,
		SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_TOTAL_SE,
		SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_TOTAL_SE_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1
),
datos_tot as (
  SELECT 
  datos.NUM_SECTION,
  SUM(sec.QTY_CLIENT) as QTY_CLIENT,
	SUM(sec.QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), SUM(datos.QTY_CLIENT)) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
   INNER JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec ON (sec.NUM_SECTION = datos.NUM_SECTION AND datos.NUM_STORE = sec.NUM_STORE)
   GROUP BY 1
ORDER BY 1, 2, 3
), obj_tot as (
	SELECT
    NUM_SECTION,
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1
), mnt_net_total as(
    SELECT 
    SUM(datos.MNT_NET) as MNT_NET_TOTAL
  FROM 
    datos_ett,
    datos_ssec
    INNER JOIN datos ON (
      datos.num_STORE = datos_ett.NUM_STORE AND 
      datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
      datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
    )
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  ORDER BY 1
)
SELECT 
  datos.NUM_SECTION,
  section.DESC_SECTION,
	cli_tot.QTY_CLIENT,
	cli_tot.QTY_CLIENT_PY2,
  mnt_net_total.MNT_NET_TOTAL,
MNT_NET_OBJ,
cli_tot.QTY_CLIENT_TOTAL_SE,
cli_tot.QTY_CLIENT_TOTAL_SE_PY2,
SAFE_DIVIDE(SUM(datos.MNT_NET) -(MNT_NET_OBJ), (MNT_NET_OBJ)) * 100 AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(cli_tot.QTY_CLIENT_TOTAL_SE - cli_tot.QTY_CLIENT_TOTAL_SE_PY2, cli_tot.QTY_CLIENT_TOTAL_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), cli_tot.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_tot.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), cli_tot.QTY_CLIENT_TOTAL_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), cli_tot.QTY_CLIENT_TOTAL_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (cli_tot.QTY_CLIENT_TOTAL_SE_PY2))) * 100 AS PRG_CART_SE2,  
SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), mnt_net_total.MNT_NET_TOTAL) * 100 AS SHARE_NET
FROM 
	datos_ett,
	datos_ssec, 
  mnt_net_total
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  INNER JOIN cli_tot ON (cli_tot.NUM_SECTION = datos.NUM_SECTION)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` section ON (datos.NUM_SECTION = section.NUM_SECTION)
  INNER JOIN obj_tot ON (obj_tot.NUM_SECTION = datos.NUM_SECTION )
  INNER JOIN datos_tot ON (datos_tot.NUM_SECTION = datos.NUM_SECTION)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
ORDER BY 1, 2', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2019, 
    'TB_TOTAL_SUBSECTION', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

WITH 
ssec AS (
SELECT DISTINCT 
	NUMRAY as NUM_SECTION, 
	CODSRAY as NUM_SUBSECTION
FROM 
    `dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_LIBSRAY` as sray
WHERE 
  sray.cod_lan = "ES"
), 
datos AS (
SELECT 
	ett.NUM_ETT AS NUM_STORE,
	ssec.NUM_SECTION, 
	ssec.NUM_SUBSECTION, 
	SUM(QTY_ART) AS QTY_ART,
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_HT) AS MNT_HT,
	SUM(MNT_MRG) AS MNT_MRG,
	SUM(MNT_STK) AS MNT_STK,
	SUM(QTY_CLIENT) AS QTY_CLIENT,
	SUM(QTY_ART_PY2) AS QTY_ART_PY2,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_HT_PY2) AS MNT_HT_PY2,
	SUM(MNT_MRG_PY2) AS MNT_MRG_PY2,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2,
	SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2,
	SUM(QTY_ART * TOP_SE2) AS QTY_ART_SE,
	SUM(MNT_NET * TOP_SE2) AS MNT_NET_SE,
	SUM(MNT_HT * TOP_SE2) AS MNT_HT_SE,
	SUM(MNT_MRG * TOP_SE2) AS MNT_MRG_SE,
	SUM(MNT_STK * TOP_SE2) AS MNT_STK_SE,
	SUM(QTY_CLIENT * TOP_SE2) AS QTY_CLIENT_SE,
	SUM(QTY_ART_PY2 * TOP_SE2) AS QTY_ART_SE_PY2,
	SUM(MNT_NET_PY2 * TOP_SE2) AS MNT_NET_SE_PY2,
	SUM(MNT_HT_PY2 * TOP_SE2) AS MNT_HT_SE_PY2,
	SUM(MNT_MRG_PY2 * TOP_SE2) AS MNT_MRG_SE_PY2,
	SUM(MNT_STK_PY2 * TOP_SE2) AS MNT_STK_SE_PY2,
	SUM(QTY_CLIENT_PY2 * TOP_SE2) AS QTY_CLIENT_SE_PY2
FROM 
	ssec, 
	`dfdp-teradata6y.BaseGeneriqueBmes.TA018_BAG_MAG` as ett
	LEFT JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` as t ON (
		t.NUM_STORE = ett.NUM_ETT AND 
		t.NUM_SECTION = ssec.NUM_SECTION AND 
		t.NUM_SUBSECTION = ssec.NUM_SUBSECTION AND 
		DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
	)
WHERE
	ett.num_ett > 1 AND ett.num_ett < 87 
GROUP BY 1, 2, 3
), 
datos_ett AS (
SELECT 
	NUM_STORE, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
),
datos_ssec AS (
SELECT 
	NUM_SECTION, 
	NUM_SUBSECTION, 
	SUM(MNT_NET) AS MNT_NET,
	SUM(MNT_NET_PY2) AS MNT_NET_PY2,
	SUM(MNT_STK) AS MNT_STK,
	SUM(MNT_STK_PY2) AS MNT_STK_PY2
FROM 
	datos
GROUP BY 1, 2
HAVING 
	COALESCE(MNT_NET, 0) <> 0 OR 
	COALESCE(MNT_NET_PY2, 0) <> 0 OR
	COALESCE(MNT_STK, 0) <> 0 OR 
	COALESCE(MNT_STK_PY2, 0) <> 0
), data_subsection as (
  SELECT
    sub.NUM_STORE,
    sub.NUM_SECTION,
    sub.NUM_SUBSECTION,
    SUM(QTY_CLIENT) as QTY_CLIENT, 
		SUM(QTY_CLIENT_PY2) AS QTY_CLIENT_PY2
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` sub
	WHERE sub.DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2, 3
  ), cli_tot as (
	SELECT
    NUM_SECTION,
    NUM_SUBSECTION,
    SUM(QTY_CLIENT) as QTY_CLIENT,
		SUM(QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
    SUM(QTY_CLIENT * TOP_SE2) as QTY_CLIENT_TOTAL_SE,
  SUM(QTY_CLIENT_PY2 * TOP_SE2) as QTY_CLIENT_TOTAL_SE_PY2,
  FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` t
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (t.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
  GROUP BY 1, 2
),
datos_tot as (
  SELECT 
  SUM(datos.QTY_CLIENT) as QTY_CLIENT,
	SUM(datos.QTY_CLIENT_PY2) as QTY_CLIENT_PY2,
  SAFE_DIVIDE(SUM(datos.MNT_NET) - SUM(datos.MNT_NET_PY2), SUM(datos.MNT_NET_PY2)) * 100 AS PRG_MNT_NET_REG_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), SUM(datos.QTY_CLIENT)) AS MNT_CART_REG, 
  SAFE_DIVIDE(SUM(datos.MNT_MRG), SUM(datos.MNT_HT)) * 100 AS PCT_MRG_REG,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK_REG,
FROM 
	datos_ett,
	datos_ssec
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SUBSECTION` sub ON (datos.NUM_STORE = sub.NUM_STORE AND sub.NUM_SECTION = datos.NUM_SECTION AND sub.NUM_SUBSECTION  = datos.NUM_SUBSECTION)
ORDER BY 1, 2, 3
), obj_tot as (
	SELECT
		SUM(MNT_NET_OBJ) AS MNT_NET_OBJ
	FROM `lz-bmes-prod-bigdata-esbm.PowerBIBmes.TA018_HI22_STORE_SECTION` sec
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (sec.NUM_STORE= store.NUM_STORE)
	WHERE DATE_BASE between DATE_TRUNC(DATE(v_date), YEAR) and DATE_SUB(DATE_ADD(DATE_TRUNC(DATE(v_date), MONTH), INTERVAL 1 MONTH), INTERVAL 1 DAY)
), mnt_net_total as(
    SELECT 
    datos.NUM_SECTION,
    SUM(datos.MNT_NET) as MNT_NET_TOTAL
  FROM 
    datos_ett,
    datos_ssec
    INNER JOIN datos ON (
      datos.num_STORE = datos_ett.NUM_STORE AND 
      datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
      datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
    )
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
    INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  GROUP BY 1
  ORDER BY 1, 2
)
SELECT 
  datos.NUM_SECTION,
  section.DESC_SECTION,
  datos.NUM_SUBSECTION,
  sub.DESC_SUBSECTION, 
	cli_tot.QTY_CLIENT,
	cli_tot.QTY_CLIENT_PY2,
  mnt_net_total.MNT_NET_TOTAL,
  cli_tot.QTY_CLIENT_TOTAL_SE,
cli_tot.QTY_CLIENT_TOTAL_SE_PY2,
	NULL AS DIF_MNT_NET_OBJ,
	SUM(datos.QTY_ART) AS QTY_ART,
SAFE_DIVIDE(SUM(datos.MNT_STK), EXTRACT(MONTH FROM v_date)) AS MNT_STK,
SAFE_DIVIDE(SUM(datos.MNT_STK_SE) - SUM(datos.MNT_STK_SE_PY2), SUM(datos.MNT_STK_SE_PY2)) * 100 AS PRG_STK_SE2,
  CAST(SAFE_DIVIDE(SUM(datos.MNT_STK) * 30, SUM(datos.MNT_NET)) AS INT64) AS NUM_DAYS_STK,
CAST(SAFE_DIVIDE(SUM(datos.MNT_STK_SE_PY2) * 30, SUM(datos.MNT_NET_SE_PY2)) AS INT64) AS NUM_DAYS_STK_PY2,
SAFE_DIVIDE(cli_tot.QTY_CLIENT_TOTAL_SE - cli_tot.QTY_CLIENT_TOTAL_SE_PY2, cli_tot.QTY_CLIENT_TOTAL_SE_PY2) * 100 AS PRG_CLIENT_SE2,
SAFE_DIVIDE(SUM(datos.QTY_ART_SE) - SUM(datos.QTY_ART_SE_PY2), SUM(datos.QTY_ART_SE_PY2)) * 100 AS PRG_ART_SE2,
	SAFE_DIVIDE(SUM(datos.QTY_ART), cli_tot.QTY_CLIENT) AS ART_CLI,
	SUM(datos.MNT_NET) AS MNT_NET,
SAFE_DIVIDE(SUM(datos.MNT_NET_SE) - SUM(datos.MNT_NET_SE_PY2), SUM(datos.MNT_NET_SE_PY2)) * 100 AS PRG_MNT_NET_SE2,
  SAFE_DIVIDE(SUM(datos.MNT_NET), cli_tot.QTY_CLIENT) AS MNT_CART,
SAFE_DIVIDE(SAFE_DIVIDE(SUM(datos.MNT_NET_SE), cli_tot.QTY_CLIENT_TOTAL_SE) - SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), cli_tot.QTY_CLIENT_TOTAL_SE_PY2), SAFE_DIVIDE(SUM(datos.MNT_NET_SE_PY2), (cli_tot.QTY_CLIENT_TOTAL_SE_PY2))) * 100 AS PRG_CART_SE2,
  SAFE_DIVIDE(SUM(MNT_MRG), SUM(MNT_HT)) * 100 AS PCT_MRG,
SAFE_DIVIDE(SUM(MNT_MRG_SE_PY2), SUM(datos.MNT_HT_SE_PY2)) * 100 AS PCT_MRG_PY2,
    SAFE_DIVIDE(SUM(datos.MNT_NET), mnt_net_total.MNT_NET_TOTAL) * 100 AS SHARE_NET

FROM 
	datos_ett,
	datos_ssec, 
  datos_tot,
  obj_tot
	INNER JOIN datos ON (
		datos.num_STORE = datos_ett.NUM_STORE AND 
		datos.NUM_SECTION = datos_ssec.NUM_SECTION AND 
		datos.NUM_SUBSECTION = datos_ssec.NUM_SUBSECTION
	)
  INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_STORE_NEW store ON (datos.NUM_STORE= store.NUM_STORE)
	INNER JOIN `lz-omes-pre-bigdata-es-bom`.DictionaryBmes.VD018_DICC_REGION_NEW reg ON (store.NUM_REGION = reg.NUM_REGION)
  INNER JOIN cli_tot ON (cli_tot.NUM_SECTION = datos.NUM_SECTION AND cli_tot.NUM_SUBSECTION = datos.NUM_SUBSECTION)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SECTION` section ON (datos.NUM_SECTION = section.NUM_SECTION)
  INNER JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_SUBSECTION` sub ON (sub.NUM_SECTION = datos.NUM_SECTION AND sub.NUM_SUBSECTION = datos.NUM_SUBSECTION)
  INNER JOIN data_subsection ON (data_subsection.NUM_STORE = datos.NUM_STORE AND data_subsection.NUM_SECTION = datos.NUM_SECTION AND data_subsection.NUM_SUBSECTION = datos.NUM_SUBSECTION)
INNER JOIN mnt_net_total ON (mnt_net_total.NUM_SECTION = datos.NUM_SECTION )
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9
ORDER BY 1, 2, 3, 4 ASC', 
    'TABLE'
);
