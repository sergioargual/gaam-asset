DELETE FROM task_sql WHERE task_id IN (2028);
INSERT INTO task_sql (
    task_id, 
    table_cod, 
    table_sql, 
    type_sql
) VALUES (
    2028, 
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
    2028, 
    'TB_DETAIL', 
    'DECLARE v_date DATE DEFAULT DATE("$(vFecha)");
DECLARE v_year,v_month INT64;

SET v_year= (select EXTRACT(YEAR FROM v_date) as num_year);
SET v_month=(select EXTRACT(MONTH FROM v_date) as num_mes);

WITH 
fou AS (
SELECT 
	fou.business_unit_supplier_identifier_erp, 
	MAX(fou.supplier_name) AS supplier_name
FROM
	`dfdp-pro-sap-finance-prod`.MasterDataFinCtrlSupplier_bmes.MasterDataFinCtrlSupplier AS fou
GROUP BY 1
)
SELECT 
	supplier_invoice_number AS NUM_FACTURA,
	inv.journal_entry_identifier AS NUM_ASIENTO_CONTABLE, 
	third_party.supplier.business_unit_supplier_identifier AS NUM_PROVEEDOR,
	ID_FISC AS NIF_PROVEEDOR, 
	fou.supplier_name AS NOMBRE_PROVEEDOR,
	supplier_invoice_payment_due_date AS FECHA_BAP_FACTURA,
	supplier_invoice_date AS FECHA_FACTURA, 
	lig.NUM_ART AS NUM_ARTICULO, 
	lib.lib_art AS NOMBRE_ARTICULO, 
	COD_EAN AS EAN,
	QTE_VALO AS CANTIDAD,
	PA_ART AS PRECIO_UNITARIO,
	MNT_VALOLIG AS PRECIO_TOTAL,
  journal_entry_posting_date AS FECHA_CONTABLE
FROM 
	`dfdp-pro-sap-finance-prod.ActJournalEntry_bmes.ActJournalEntryEconomic` as act, 
	act.journal_entry_type.labels_translation as lab
	INNER JOIN `dfdp-pro-sap-finance-prod.AccountHierarchy_bmes.AccountHierarchy` as h ON (
		accounting_account_identifier = act.accounting_account.accounting_account_number
	)
	LEFT JOIN fou ON (
		fou.business_unit_supplier_identifier_erp = third_party.supplier.business_unit_supplier_identifier 
	)
	LEFT JOIN `dfdp-teradata6y`.SuppliersReferencingBmes.TD018_RFO_FOUCOM_V2 AS fou2 ON (
		fou2.num_foucom = CAST(third_party.supplier.business_unit_supplier_identifier AS INT64) * 10
	)
	INNER JOIN `dfdp-pro-sap-finance-prod.InvoiceReportFI_bmes.Invoice` as inv ON (
		inv.journal_entry_identifier = act.journal_entry_identifier AND
		inv.accounting_period_fiscal_year = act.accounting_period_fiscal_year
	)
	INNER JOIN `dfdp-teradata6y`.StoreReceptionsBmes.TF018_RMA_LIG AS lig ON (
		lig.NUM_CDEFOUMAG = CASE WHEN TRIM(UPPER(journal_entry_transaction_document_type)) = ''PO'' THEN CAST(journal_entry_transaction_document_identifier AS INT64) ELSE NULL END AND 
		lig.NUM_ETT > 1 AND
		CONCAT(CASE WHEN lig.NUM_ETT <= 87 THEN ''1E'' ELSE ''3E'' END, FORMAT(''%03d'', lig.NUM_ETT), ''00000'') = act.profit_center.profit_center_code
	)
	INNER JOIN `dfdp-teradata6y.ProductCatalogBmes.TD018_RAR_LIBART` lib ON (lib.num_cen = lig.num_cen AND lib.num_art = lig.num_art and lib.cod_lan = ''ES'')
WHERE 
	h.accounting_hierarchy_identifier = ''ZES2'' AND 
	(
		(accounting_account.accounting_account_number BETWEEN 6000000 AND 7999999) OR 
		(accounting_account.accounting_account_number BETWEEN 9000000 AND 9999999)
	) AND
	lab.accounting_document_lang_code = ''ES'' AND
	act.accounting_period_fiscal_year = v_year AND 
	act.accounting_period_name = v_month
	AND 1=1
ORDER BY 1, 2, 3, 4, 5, 6, 7, 8', 
    'TABLE'
);
