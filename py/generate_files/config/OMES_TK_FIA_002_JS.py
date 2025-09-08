from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 4 
TASK_NAME = "OMES-TK-FIA-002-JS"
FILENAME_TEMPLATE = "RPOMES-TK-FIA-002.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "true"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/OMES-TK-FIA-002/OMES-TK-FIA-002-JS"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_REPORT"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/OMES-TK-FIA-002-SPLIT.sql", 
    f"{PATH_SQL_FILE}/OMES-TK-FIA-002-REPORT.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE", 
    "store.NUM_STORE"
]

DAG_ID = "kiosco_output_autoexport_bq_web_omes-tk-fia-002-js"
TAGS = "['kiosco','output','autoexport', 'omes-tk-fia-002']"
# Programación diaria
START_DATE = "2023, 8, 2, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "30 7 * * *" 
AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
