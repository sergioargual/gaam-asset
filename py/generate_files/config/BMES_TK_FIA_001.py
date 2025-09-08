from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 5 
TASK_NAME = "BMES-TK-FIA-001"
FILENAME_TEMPLATE = "RPBMES-TK-FIA-001.xlsx"
GENERATION_FULL = "true"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "NULL"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-TK-FIA-001/BMES-TK-FIA-001/SQL"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SUMMARY", 
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-TK-FIA-001-SUMMARY.sql", 
    f"{PATH_SQL_FILE}/BMES-TK-FIA-001-DETAIL.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "LIGCAI.NUM_ETT", 
    "LIGCAI.NUM_ETT"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-tk-fia-001"
TAGS = "['kiosco','output','autoexport', 'bmes-tk-fia-001']"
START_DATE = "2023, 7, 17, 0, 0" # Esta fecha debe ser el lunes de esta semana si queremos que se ejecute el lunes de la semana siguiente. En otro caso poner el lunes de la semana anterior
SCHEDULE_INTERVAL = "30 7 * * 1"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+6)).strftime('%Y-%m-%d')"
