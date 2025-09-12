from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 10 # Cantidad de split que queremos. Si no queremos hacer split, poner 1

TASK_ID_INIT = 1000 # 1000: Aitor | 2000: Daniel | 3000: Sergio | 4000: Andrés
TASK_NAME = "BMES-ST-CAL-003-JS"
FILENAME_TEMPLATE = "RPBMES-ST-CAL-003.xlsx"
GENERATION_FULL = "false"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "true"
# GENERATION_SPLIT_BY_STORE_FIELD = "NULL" # Si no aplica el campo para el split
GENERATION_SPLIT_BY_STORE_FIELD = "COD_STORE"
# GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL" # Si no aplica el campo para el split
GENERATION_SPLIT_BY_SECTOR_FIELD = "COD_SECTOR"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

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
# LIST_STORE_FILTER = [] # Si no hay que aplicar el filtro sobre almacén
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE", 
    "stk.NUM_STORE"
]

DAG_ID = "kiosco_output_autoexport_bq_web_bmes-st-cal-003-js-a"
TAGS = "['kiosco','output','autoexport']"
# # Programación diaria
# START_DATE = "2023, 7, 10, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
# SCHEDULE_INTERVAL = "45 8 * * *" 
# AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
# Programación semanal los lunes
START_DATE = "2023, 7, 10, 0, 0" # Esta fecha debe ser el lunes de esta semana si queremos que se ejecute el lunes de la semana siguiente. En otro caso poner el lunes de la semana anterior
SCHEDULE_INTERVAL = "45 8 * * 1"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+6)).strftime('%Y-%m-%d')"
# # Programación mensual los 1 de cada mes
# START_DATE = "2023, 7, 1, 0, 0" # Esta fecha debe ser el 1 del mes actual si queremos que se ejecute por primera vez el mes siguiente
# SCHEDULE_INTERVAL = "45 8 1 * *"
# AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d')"