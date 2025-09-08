DELETE FROM task_sql WHERE task_id IN (1065);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1065, 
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
    1065, 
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
	AND 1=1
ORDER BY 1, 3', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1065, 
    'TB_SUMMARY', 
    'WITH botouch_pos AS (
SELECT
    date(photo_date) AS date_photo,
    store_id,
    product_id,
    product,
    alley_id,
    orientation,
    adress,
    position,
    level,
    quantity as quantity_botouch
FROM
    `rio-mobility-bmes-dpsop.botouch_report.topstock_photo` toph
WHERE
    toph.product_id is not null
),
botouch_agr AS (
SELECT
    product_id,
    store_id,
    sum(quantity) as quantity_botouch_agr
FROM
    `rio-mobility-bmes-dpsop.botouch_report.topstock_photo` toph
WHERE
    toph.product_id is not null
GROUP BY 1,2
),
sap AS (
SELECT
    sourcingLocationIdentifier AS store_id,
    cast(productBUReference AS INT) AS product_id,
    any_value(if(physicalStockQualification =''showroom'', physicalStockQuantity, null)) AS showroom,
    any_value(if(physicalStockQualification =''supplierReturn'', physicalStockQuantity, null)) AS supplier_return,
    any_value(if(physicalStockQualification =''remoteSite'', physicalStockQuantity, null)) AS remote_site,
    any_value(if(physicalStockQualification =''customerReserved'', physicalStockQuantity, null)) AS customer_reserved,
    stockAvailable.availableStockOnHand.availableStockOnHandQuantity AS stock_on_hand,
    stockValuationBasis.stockValuationBasisQuantityInStock AS basis_quantity_in_stock
FROM
    `dfdp-pro-sap-rer-prod.Stock_bmes.Stock` st,
    unnest(physicalStockDetails) AS phst
GROUP BY
    1,2,7,8
),
art as (
SELECT
    num_art,
    num_section,
    num_subsection,
    desc_art,
    cod_gamma
FROM `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_ARTICLE`
), 
step1 as (
SELECT
    botouch_pos.date_photo,
    botouch_pos.store_id,
    art.num_section,
    art.num_subsection,
    botouch_pos.product_id,
    botouch_pos.product,
    botouch_pos.alley_id,
    botouch_pos.orientation,
    botouch_pos.adress,
    botouch_pos.position,
    botouch_pos.level,
    botouch_pos.quantity_botouch,
    botouch_agr.quantity_botouch_agr,
    sap.showroom,
    sap.supplier_return,
    sap.remote_site,
    sap.customer_reserved,
    sap.stock_on_hand,
    sap.basis_quantity_in_stock,
    (sap.basis_quantity_in_stock-botouch_agr.quantity_botouch_agr) as dif_quantity_sap_botouch
FROM
    botouch_pos
LEFT JOIN botouch_agr
       ON botouch_agr.product_id = botouch_pos.product_id AND botouch_agr.store_id = botouch_pos.store_id
LEFT JOIN art
       ON art.num_art = botouch_agr.product_id
INNER JOIN sap
        ON botouch_pos.store_id = sap.store_id
       AND botouch_pos.product_id = sap.product_id
), 
step2 AS (
SELECT
    date_photo,
    store_id,
    num_section,
    num_subsection,
    product_id,
    product,
    alley_id,
    orientation,
    adress,
    position,
    level,
    quantity_botouch,
    quantity_botouch_agr,
    showroom,
    supplier_return,
    remote_site,
    customer_reserved,
    stock_on_hand,
    basis_quantity_in_stock,
    dif_quantity_sap_botouch
FROM
	step1
where 
	store_id > 1 and store_id < 87 and 
	dif_quantity_sap_botouch < 0
)
SELECT 
	COD_STORE,
	COD_SECTOR, 
	art.NUM_SECTION, 
    product_id,
    product,
    MAX(showroom) AS showroom,
    MAX(supplier_return) AS supplier_return,
    MAX(customer_reserved) AS customer_reserved,
    MAX(stock_on_hand) AS stock_on_hand,
    MAX(basis_quantity_in_stock) AS basis_quantity_in_stock,
    MAX(quantity_botouch_agr) AS quantity_botouch_agr, 
    MAX(dif_quantity_sap_botouch) AS dif_quantity_sap_botouch
FROM 
	step2
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = step2.store_id)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.NUM_ART = step2.product_id)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = step2.num_section)	
WHERE 
	(1 = 1)
	AND 1=1
GROUP BY 1, 2, 3, 4, 5
ORDER BY 
	COD_STORE,
	art.NUM_SECTION, 
    product_id,
    product
;', 
    'TABLE'
);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    1065, 
    'TB_DETAIL', 
    'WITH botouch_pos AS (
SELECT
    date(photo_date) AS date_photo,
    store_id,
    product_id,
    product,
    alley_id,
    orientation,
    adress,
    position,
    level,
    quantity as quantity_botouch
FROM
    `rio-mobility-bmes-dpsop.botouch_report.topstock_photo` toph
WHERE
    toph.product_id is not null
),
botouch_agr AS (
SELECT
    product_id,
    store_id,
    sum(quantity) as quantity_botouch_agr
FROM
    `rio-mobility-bmes-dpsop.botouch_report.topstock_photo` toph
WHERE
    toph.product_id is not null
GROUP BY 1,2
),
sap AS (
SELECT
    sourcingLocationIdentifier AS store_id,
    cast(productBUReference AS INT) AS product_id,
    any_value(if(physicalStockQualification =''showroom'', physicalStockQuantity, null)) AS showroom,
    any_value(if(physicalStockQualification =''supplierReturn'', physicalStockQuantity, null)) AS supplier_return,
    any_value(if(physicalStockQualification =''remoteSite'', physicalStockQuantity, null)) AS remote_site,
    any_value(if(physicalStockQualification =''customerReserved'', physicalStockQuantity, null)) AS customer_reserved,
    stockAvailable.availableStockOnHand.availableStockOnHandQuantity AS stock_on_hand,
    stockValuationBasis.stockValuationBasisQuantityInStock AS basis_quantity_in_stock
FROM
    `dfdp-pro-sap-rer-prod.Stock_bmes.Stock` st,
    unnest(physicalStockDetails) AS phst
GROUP BY
    1,2,7,8
),
art as (
SELECT
    num_art,
    num_section,
    num_subsection,
    desc_art,
    cod_gamma
FROM `lz-bmes-prod-bigdata-esbm.DictionaryBmes.VD018_DICC_ARTICLE`
), 
step1 as (
SELECT
    botouch_pos.date_photo,
    botouch_pos.store_id,
    art.num_section,
    art.num_subsection,
    botouch_pos.product_id,
    botouch_pos.product,
    botouch_pos.alley_id,
    botouch_pos.orientation,
    botouch_pos.adress,
    botouch_pos.position,
    botouch_pos.level,
    botouch_pos.quantity_botouch,
    botouch_agr.quantity_botouch_agr,
    sap.showroom,
    sap.supplier_return,
    sap.remote_site,
    sap.customer_reserved,
    sap.stock_on_hand,
    sap.basis_quantity_in_stock,
    (sap.basis_quantity_in_stock-botouch_agr.quantity_botouch_agr) as dif_quantity_sap_botouch
FROM
    botouch_pos
LEFT JOIN botouch_agr
       ON botouch_agr.product_id = botouch_pos.product_id AND botouch_agr.store_id = botouch_pos.store_id
LEFT JOIN art
       ON art.num_art = botouch_agr.product_id
INNER JOIN sap
        ON botouch_pos.store_id = sap.store_id
       AND botouch_pos.product_id = sap.product_id
)
SELECT
	COD_STORE,
	COD_SECTOR, 
    date_photo,
    store_id,
    step1.num_section,
    num_subsection,
    product_id,
    product,
    alley_id,
    orientation,
    adress,
    position,
    level,
    quantity_botouch
FROM
	step1
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = step1.store_id)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS storesec ON (storesec.num_section = step1.num_section)
where 
	store_id > 1 and store_id < 87 and 
	dif_quantity_sap_botouch < 0
	AND 1=1
ORDER BY 
    step1.num_section,
    num_subsection,
    product_id,
    product,
    alley_id
;', 
    'TABLE'
);
