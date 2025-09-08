from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 2028 
TASK_NAME = "OMES-FIN-IMP-001"
FILENAME_TEMPLATE = "RPOMES-FIN-IMP-001.xlsx"
GENERATION_FULL = "true"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "NULL"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "xlsx"
BUCKET_ID = 1 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/OMES-FIN-IMP-001/SQL"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_DETAIL"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/OMES-FIN-IMP-001-DETAIL.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE"
]
LIST_STORE_FILTER = [
    ""
]

DAG_ID = "kiosco_output_autoexport_bq_web_omes-fin-imp-001"
TAGS = "['kiosco','output','autoexport', 'omes-fin-imp-001']"
# Programación mensual los 1 de cada mes
START_DATE = "2023, 10, 1, 0, 0" # Esta fecha debe ser el 1 del mes actual si queremos que se ejecute por primera vez el mes siguiente
SCHEDULE_INTERVAL = "45 8 1 * *"
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d')"
