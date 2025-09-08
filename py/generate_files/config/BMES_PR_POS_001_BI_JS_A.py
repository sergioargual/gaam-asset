from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 2007
TASK_NAME = "BMES-PR-POS-001-BI-JS-A"
FILENAME_TEMPLATE = "RPBMES-PR-POS-001-BI-A.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "true"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-PR-POS-001-A\BMES-PR-POS-001-BI-JS-A"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_SUMMARY",
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-PR-POS-001-BI-JS-A-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMES-PR-POS-001-BI-JS-A-SUMMARY.sql",
    f"{PATH_SQL_FILE}/BMES-PR-POS-001-BI-JS-A-DETAIL.sql"    
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE", 
    "st.NUM_STORE",
    "st.NUM_STORE"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-pr-pos-001-A"
TAGS = "['kiosco','output','autoexport', 'bmes-pr-pos-001-A']"
# Programación mensual los 1 de cada mes
START_DATE = "2023, 7, 1, 0, 0" 
SCHEDULE_INTERVAL = "45 8 1 * *"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d')"