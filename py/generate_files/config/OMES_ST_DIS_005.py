from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 3030 
TASK_NAME = "OMES-IVALIS-2"
FILENAME_TEMPLATE = "NULL"
GENERATION_FULL = "true"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "NULL"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "csv"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/OMES-ST-DIS-005/IVALIS-2"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/TB_DETAIL.sql", 
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE"
]
LIST_STORE_FILTER = [
    ""
]

DAG_ID = "kiosco_output_autoexport_bq_web_omes-st-dis-005"
TAGS = "['kiosco','output','autoexport', 'omes-st-dis-005']"
# Programación diaria
START_DATE = "2024, 1, 16, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "0 8 * * *" 
AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
