DELETE FROM task_sql WHERE task_id IN (3031);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3031, 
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
    3031, 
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
ORDER BY 1;
', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3031, 
    'TB_DETAIL', 
    'DECLARE vPriceDate DATE DEFAULT CURRENT_DATE();

with art as (
SELECT DISTINCT
  art.NUM_ART,
  art.NUM_SECTION,
  art.COD_EAN_OMES,
  sup.COD_EAN_SUPPLIER,
  art.DESC_ART,
  art.COD_GAMMA,
  sup.NUM_SUPPLIER
FROM
  `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_ARTICLE` art
LEFT JOIN `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VR018_DICC_STORE_SUPPLIER_ARTICLE` sup
       ON art.NUM_ART = sup.NUM_ART
WHERE
  art.NUM_ART NOT between 49000000 and 49999999
),
prx_acn  as (
SELECT DISTINCT
    prx.NUM_ART, 
    prx.DAT_DEBAPP, 
    COALESCE(DATE_ADD(LEAD(dat_debapp) OVER (PARTITION BY prx.NUM_ART ORDER BY prx.NUM_ART, DAT_DEBAPP asc), INTERVAL -1 DAY), date(''9999-12-31'')) AS DAT_FINAPP, 
    PRX_VTE,
    ''PRX_ACON'' AS TYP_PRX
FROM
    `dfdp-teradata6y.StoreSuppliersProductBmes.TF018_AMF_PRXVTE` AS prx
WHERE 
    NUM_CEN = 911 AND 
    COD_STA = 1 AND 
    NUM_ORIPRXVTE = 0 AND 
    NUM_TYPPRXVTE = 1 AND
    DAT_FINAPP is not null
AND
    vPriceDate between DAT_DEBAPP and DAT_FINAPP

)
SELECT DISTINCT
    art.COD_EAN_OMES AS EAN,
    art.NUM_ART AS ARTICULO,
    art.DESC_ART AS DESCRIPCION,
    art.NUM_SECTION AS REPARTO,
    prx_acn.PRX_VTE AS PV,
    art.COD_GAMMA AS GAMMA,
    ''Activo''  AS STATUS,
    1 AS TIPO
FROM art
    LEFT JOIN prx_acn ON prx_acn.NUM_ART = art.NUM_ART
WHERE
    prx_acn.PRX_VTE IS NOT NULL
UNION ALL
SELECT DISTINCT
    art.COD_EAN_SUPPLIER AS EAN,
    art.NUM_ART AS ARTICULO,
    art.DESC_ART AS DESCRIPCION,
    art.NUM_SECTION AS REPARTO,
    prx_acn.PRX_VTE AS PV,
    art.COD_GAMMA AS GAMMA,
    ''Activo''  AS STATUS,
    1 AS TIPO
FROM art
    LEFT JOIN prx_acn ON prx_acn.NUM_ART = art.NUM_ART
WHERE
    art.COD_EAN_SUPPLIER IS NOT NULL
AND
    prx_acn.PRX_VTE IS NOT NULL', 
    'TABLE'
);
