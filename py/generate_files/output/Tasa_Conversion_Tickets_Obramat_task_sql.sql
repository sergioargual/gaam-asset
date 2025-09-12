DELETE FROM task_sql WHERE task_id IN (2037);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2037, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
SELECT
	LIG.NUM_ETT												AS NUM_STORE,
	LEFT(FORMAT("%06d", heu_tic), 2)	AS HOUR,
	LIG.DAT_VTE												AS DATE_SALES,
	COUNT(DISTINCT (CONCAT(CAST(LIG.DAT_VTE AS STRING),
						   CAST(LIG.NUM_ETT AS STRING),
						   CAST(LIG.NUM_CAI AS STRING),
						   CAST(LIG.HEU_TIC AS STRING),
						   CAST(LIG.NUM_TIC AS STRING))))	AS NUM_TICKETS
FROM
     `dfdp-teradata6y`.SalesBmes.TF018_VTE_LIGTICCAI AS LIG
     INNER JOIN `dfdp-teradata6y`.SalesBmes.TD018_VTE_TRN TRN ON (TRN.NUM_TYPTRN = LIG.NUM_TYPTRN AND TRN.COD_TYPVTE <> 0)
     INNER JOIN `dfdp-teradata6y`.ProductCatalogBmes.TA018_RAR_ART ART ON (LIG.NUM_ART = ART.NUM_ART AND ART.NUM_TYPART NOT IN (2, 3, 9))
WHERE
  LIG.DAT_VTE = v_date
GROUP BY NUM_STORE, HOUR, DATE_SALES
ORDER BY NUM_STORE, DATE_SALES, HOUR;', 
    'TABLE'
);
