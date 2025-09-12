DELETE FROM task_sql WHERE task_id IN (36);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    36, 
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
    36, 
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
	COD_SECTOR <> ''99'' AND 
	NUM_STORE = 14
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
    36, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");

SELECT 
	store.COD_STORE, 
	sec.COD_SECTOR, 
	inv.NUM_STORE,
	art.NUM_SECTION, 
	art.NUM_SUBSECTION, 
	typ.DESC_TYPE, 
	styp.DESC_SUBTYPE, 
	inv.NUM_ART,
	art.DESC_ART, 
	inv.COD_GAMMA,
	inv.COD_EAN,
	inv.PRICE_STORE
FROM 
	NPrintingBmes.TH018_INV_STORE_PARTIAL AS inv
	INNER JOIN DictionaryBmes.VD018_DICC_STORE AS store ON (store.NUM_STORE = inv.NUM_STORE)
	INNER JOIN DictionaryBmes.VD018_DICC_ARTICLE AS art ON (art.num_art = inv.num_art)
	INNER JOIN DictionaryBmes.VD018_DICC_SECTOR_SECTION AS sec ON (sec.num_section = art.num_section)	
	INNER JOIN DictionaryBmes.VD018_DICC_TYPE AS typ ON (
		typ.NUM_SECTION = art.NUM_SECTION AND 
		typ.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		typ.NUM_TYPE = art.NUM_TYPE  
	)	
	INNER JOIN DictionaryBmes.VD018_DICC_SUBTYPE AS styp ON (
		styp.NUM_SECTION = art.NUM_SECTION AND 
		styp.NUM_SUBSECTION = art.NUM_SUBSECTION AND 
		styp.NUM_TYPE = art.NUM_TYPE AND
		styp.NUM_SUBTYPE = art.NUM_SUBTYPE  
	)	
WHERE 
	inv.DATE_INV = v_date+1 AND 
	inv.NUM_STORE = 14
	AND 1=1
ORDER BY 
	store.COD_STORE, 
	art.NUM_SECTION, 
	sec.COD_SECTOR, 
	inv.PRICE_STORE DESC,
	art.NUM_SUBSECTION, 
	typ.DESC_TYPE,
	styp.DESC_SUBTYPE,
	inv.NUM_ART
; 
', 
    'TABLE'
);
