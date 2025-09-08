from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 1065 
TASK_NAME = "OMES-ST-FIA-010-JS-A"
FILENAME_TEMPLATE = "RPOMES-ST-FIA-010-A.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "true"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/OMES-ST-FIA-010-A/OMES-ST-FIA-010-JS-A"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_SUMMARY",  
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/OMES-ST-FIA-010-JS-A-SPLIT.sql", 
    f"{PATH_SQL_FILE}/OMES-ST-FIA-010-JS-A-SUMMARY.sql", 
    f"{PATH_SQL_FILE}/OMES-ST-FIA-010-JS-A-DETAIL.sql"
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
    "step2.store_id",
    "step1.store_id"
]

DAG_ID = "kiosco_output_autoexport_bq_web_omes-st-fia-010-js-a"
TAGS = "['kiosco','output','autoexport', 'omes-st-fia-010']"
# Programación diaria
START_DATE = "2023, 8, 1, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "45 8 * * *" 
AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
