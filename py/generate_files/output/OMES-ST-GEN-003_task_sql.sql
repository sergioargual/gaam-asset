DELETE FROM task_sql WHERE task_id IN (3028);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3028, 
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
    3028, 
    'TB_SPLIT', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT DISTINCT
  lib_vil,
  cod_tiers
FROM 
	`dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_LIEU_LIVRAISON`
WHERE cod_tiers IS NOT NULL

', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3028, 
    'TB_SUMMARY', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

DECLARE vDateOrder DATE DEFAULT v_date-5;

WITH ord as (
SELECT
  typ_fap,
  num_cde,
  num_ray,
  dat_liv_transit,
  dat_liv_fin,
  dat_cde,
  num_ett
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_COMMANDE`
),
ord_lin as (
SELECT
  distinct count(a.num_lig) OVER (PARTITION BY a.NUM_CDE)as No_Lineas,
  sum(b.top_2080) OVER(PARTITION BY a.NUM_CDE) as No_Hiper_1000,
  ref_int_pro,
  a.num_cde
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_LIGNES_COMMANDE` a
  LEFT JOIN `lz-bmes-prod-datalake-esbm.DictionaryBmes.TD018_DICC_ARTICLE` b
    ON cast(a.ref_int_pro as INT) = b.num_art
),
liv as (
SELECT
  num_cde,
  cod_tiers
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_LIEU_LIVRAISON`
),
fou as (
SELECT
  num_cde,
  codfou,
  rai_soc
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_FOURNISSEUR`
),
sto as (
SELECT
  NUM_STORE,
  DESC_STORE_SHORT
FROM `lz-bmes-prod-datalake-esbm.DictionaryBmes.TD018_DICC_STORE`
UNION ALL
SELECT
  NUM_STORE,
  DESC_STORE_SHORT
FROM `lz-bmes-prod-datalake-esbm.DictionaryBmes.TD018_DICC_DISTRIB_PLATFORM` 
)
SELECT distinct
  liv.cod_tiers as TRANSIT_LOCATION,
  ord.typ_fap as CIRCUIT,
  ord_lin.No_Hiper_1000 as NUM_HIPER_1000,
  ord.num_cde as ORDER,
  ord.num_ett as NUM_DESTINY_STORE,
  sto.desc_store_short as DESTINY_STORE,
  ord.num_ray as SECTION,
  fou.codfou as COD_SUPP,
  fou.rai_soc as SUPP,
  ord.dat_liv_transit as DATE_RECEPTION_THEORICAL,
  ord_lin.No_Lineas as NUM_LINES,
  ord.dat_cde as DATE_DOC,
  ord.dat_liv_fin as REAL_FINAL_DATE_RECEPTION
FROM
  ord
  LEFT JOIN ord_lin
    ON ord.num_cde = ord_lin.num_cde
  LEFT JOIN liv
    ON ord.num_cde = liv.num_cde
  LEFT JOIN fou
    ON ord.num_cde = fou.num_cde
  LEFT JOIN sto
    ON ord.num_ett = sto.num_store  
WHERE ord.dat_cde = vDateOrder
-- AND (liv.cod_tiers in (''301'',''302'',''303'') or ord.num_ett > 89)
AND ord.num_ett > 89', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    3028, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

DECLARE vDateOrder DATE DEFAULT v_date-5;

WITH ord as (
SELECT
  typ_fap,
  num_cde,
  num_ray,
  dat_liv_transit,
  dat_liv_fin,
  dat_cde,
  num_ett
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_COMMANDE`
),
ord_lin as (
SELECT
  distinct count(a.num_lig) OVER (PARTITION BY a.NUM_CDE)as No_Lineas,
  sum(b.top_2080) OVER(PARTITION BY a.NUM_CDE) as No_Hiper_1000,
  ref_int_pro as NUM_ART,
  b.desc_art,
  qte_cde,
  b.TOP_2080,
  a.num_cde
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_LIGNES_COMMANDE` a
  LEFT JOIN `lz-bmes-prod-datalake-esbm.DictionaryBmes.TD018_DICC_ARTICLE` b
    ON cast(a.ref_int_pro as INT) = b.num_art
  LEFT JOIN `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_QUANTITES` c
    ON a.num_cde = c.num_cde and a.num_lig = c.num_lig
),
liv as (
SELECT
  num_cde,
  cod_tiers
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_LIEU_LIVRAISON`
),
fou as (
SELECT
  num_cde,
  codfou,
  rai_soc
FROM
  `dfdp-nfi-smtprd.SmartOrdersBmes.TCGEN_CDE_SAPSMART_FOURNISSEUR`
),
sto as (
SELECT
  NUM_STORE,
  DESC_STORE_SHORT
FROM `lz-bmes-prod-datalake-esbm.DictionaryBmes.TD018_DICC_STORE`
UNION ALL
SELECT
  NUM_STORE,
  DESC_STORE_SHORT
FROM `lz-bmes-prod-datalake-esbm.DictionaryBmes.TD018_DICC_DISTRIB_PLATFORM` 
)
SELECT distinct
  ord.num_cde as ORDER,
  ord_lin.TOP_2080 as HIPER_1000,
  ord.num_ett as NUM_DESTINY_STORE,
  sto.desc_store_short as DESTINY_STORE,
  ord.num_ray as SECTION,
  fou.codfou as COD_SUPPLIER,
  fou.rai_soc as SUPPLIER,
  ord_lin.NUM_ART as COD_PRODUCT,
  ord_lin.DESC_ART as PRODUCT,
  ord_lin.qte_cde as QTY
FROM
  ord
  LEFT JOIN ord_lin
    ON ord.num_cde = ord_lin.num_cde
  LEFT JOIN liv
    ON ord.num_cde = liv.num_cde
  LEFT JOIN fou
    ON ord.num_cde = fou.num_cde
  LEFT JOIN sto
    ON ord.num_ett = sto.num_store  
WHERE ord.dat_cde = vDateOrder
-- AND (liv.cod_tiers in (''301'',''302'',''303'') or ord.num_ett > 89)
AND ord.num_ett > 89', 
    'TABLE'
);
