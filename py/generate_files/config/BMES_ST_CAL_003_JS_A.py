from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 10 

TASK_ID_INIT = 1009 
TASK_NAME = "BMES-ST-CAL-003-JS-A"
FILENAME_TEMPLATE = "RPBMES-ST-CAL-003-A.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "true"
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
# BUCKET_ID = 1 # STAGING - PRE y PRO
BUCKET_ID = 2 # RAW-NPRINTING - PRO

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMES-ST-CAL-003-A/BMES-ST-CAL-003-JS-A"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT", 
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMES-ST-CAL-003-JS-A-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMES-ST-CAL-003-JS-A-DETAIL.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE"
]
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE", 
    "stk.NUM_STORE"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-st-cal-003-js-a"
TAGS = "['kiosco','output','autoexport', 'bmes-st-cal-003']"
# Programación semanal los lunes
START_DATE = "2023, 7, 10, 0, 0" # Esta fecha debe ser el lunes de esta semana si queremos que se ejecute el lunes de la semana siguiente. En otro caso poner el lunes de la semana anterior
SCHEDULE_INTERVAL = "45 8 * * 1"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+6)).strftime('%Y-%m-%d')"
