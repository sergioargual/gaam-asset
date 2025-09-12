from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 1055 
TASK_NAME = "BMES-PR-DES-002"
FILENAME_TEMPLATE = "RPBMES-PR-DES-002.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "true"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-PR-DES-002/BMES-PR-DES-002"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_DAY", 
    "TB_MONTH"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-PR-DES-002-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMES-PR-DES-002-DAY.sql",
    f"{PATH_SQL_FILE}/BMES-PR-DES-002-MONTH.sql"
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
    "mrg.NUM_STORE",
    "mrg.NUM_STORE"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-pr-des-002"
TAGS = "['kiosco','output','autoexport', 'bmes-pr-des-002']"
# Programación mensual los 1 de cada mes
START_DATE = "2023, 7, 31, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "0 8 * * *" 
AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
