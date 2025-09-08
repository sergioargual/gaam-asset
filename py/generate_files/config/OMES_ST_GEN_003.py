from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 3028 
TASK_NAME = "OMES-ST-GEN-003"
FILENAME_TEMPLATE = "RPOMES-ST-GEN-003.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "true"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "cod_tiers"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/OMES-ST-GEN-003/OMES-ST-GEN-003"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_SUMMARY",  
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/OMES-ST-GEN-003-SPLIT.sql", 
    f"{PATH_SQL_FILE}/OMES-ST-GEN-003-SUMMARY.sql", 
    f"{PATH_SQL_FILE}/OMES-ST-GEN-003-DETAIL.sql"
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

DAG_ID = "kiosco_output_autoexport_bq_web_omes-st-gen-003"
TAGS = "['kiosco','output','autoexport', 'omes-st-gen-003']"
# Programación diaria
START_DATE = "2023, 11, 30, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "45 8 * * *" 
AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
