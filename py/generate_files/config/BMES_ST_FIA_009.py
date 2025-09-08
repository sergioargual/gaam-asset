from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 3010 
TASK_NAME = "BMES-ST-FIA-009"
FILENAME_TEMPLATE = "RPBMES-ST-FIA-009.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "true"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-ST-FIA-009/BMES-ST-FIA-009"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_DM_MONTH",
    "TB_DM_YTD",
    "TB_RCT_MONTH",
    "TB_RCT_YTD",
    "TB_CSN_MONTH",
    "TB_CSN_YTD"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-DM_MONTH.sql",
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-DM_YTD.sql",
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-RCT_MONTH.sql",
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-RCT_YTD.sql",
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-CSN_MONTH.sql",
    f"{PATH_SQL_FILE}/BMES-ST-FIA-009-CSN_YTD.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE", 
    "stk.NUM_STORE",
    "stk.NUM_STORE",
    "stk.NUM_STORE",
    "stk.NUM_STORE",
    "stk.NUM_STORE",
    "stk.NUM_STORE"
    
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-st-fia-009"
TAGS = "['kiosco','output','autoexport', 'bmes-st-fia-009']"
# Programación mensual los 1 de cada mes
START_DATE = "2023, 7, 1, 0, 0" 
SCHEDULE_INTERVAL = "45 8 1 * *"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d')"