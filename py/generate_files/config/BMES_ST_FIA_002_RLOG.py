from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1

TASK_ID_INIT = 3000 
TASK_NAME = "BMES-ST-FIA-002-RLOG"
FILENAME_TEMPLATE = "BMES-ST-FIA-002-RLOG.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "true"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING - PRE y PRO
# BUCKET_ID = 2 # RAW-NPRINTING - PRO

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-ST-FIA-002/BMES-ST-FIA-002-RLOG"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT", 
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-ST-FIA-002-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMES-ST-FIA-002-DETAIL.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "COD_STORE", 
    "store.COD_STORE"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-st-fia-002-rlog"
TAGS = "['kiosco','output','autoexport', 'bmes-st-fia-002']"
# Programación semanal los lunes
START_DATE = "2023, 7, 17, 0, 0" # Esta fecha debe ser el lunes de esta semana si queremos que se ejecute el lunes de la semana siguiente. En otro caso poner el lunes de la semana anterior
SCHEDULE_INTERVAL = "45 8 * * 1"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+6)).strftime('%Y-%m-%d')"
