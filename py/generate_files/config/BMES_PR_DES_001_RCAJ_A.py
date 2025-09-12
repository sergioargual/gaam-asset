from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 1061 
TASK_NAME = "BMES-PR-DES-001-RCAJ-A"
FILENAME_TEMPLATE = "RPBMES-PR-DES-001-RCAJ-A.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "true"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-PR-DES-001-RCAJ-A/BMES-PR-DES-001-RCAJ-A"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-PR-DES-001-RCAJ-A-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMES-PR-DES-001-RCAJ-A-DETAIL.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE", 
    "step6.NUM_ETT"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-pr-des-001-rcaj-a"
TAGS = "['kiosco','output','autoexport', 'bmes-pr-des-001']"
# Programación diaria
START_DATE = "2023, 8, 1, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "45 8 * * *" 
AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
