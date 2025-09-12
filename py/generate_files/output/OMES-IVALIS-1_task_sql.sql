DELETE FROM task_sql WHERE task_id IN (3029);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3029, 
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
    3029, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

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
prx_acn  as (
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
    v_date between DAT_DEBAPP and DAT_FINAPP

)
SELECT DISTINCT
   CONCAT (LPAD(art.COD_EAN_SUPPLIER,13),
           LPAD(cast (art.NUM_ART as string),8),
           LPAD(art.DESC_ART,30),
           FORMAT( ''%02d'',art.NUM_SECTION),
           LPAD(CAST(FORMAT(''%0.2f'',prx_acn.PRX_VTE) as string),8)
           ) AS EANS_IVALIS_I
FROM art
    LEFT JOIN prx_acn ON prx_acn.NUM_ART = art.NUM_ART
WHERE
    COD_EAN_SUPPLIER IS NOT NULL
AND
    prx_acn.PRX_VTE IS NOT NULL', 
    'TABLE'
);
