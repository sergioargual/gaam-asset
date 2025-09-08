from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 # Cantidad de split que queremos. Si no queremos hacer split, poner 1

TASK_ID_INIT = 2021 # 1000: Aitor | 2000: Daniel | 3000: Sergio | 4000: Andrés
TASK_NAME = "HI22 mes acum reprocess"
FILENAME_TEMPLATE = "hi22-acum-[DATE_MONTH].xlsx"
GENERATION_FULL = "true"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
# GENERATION_SPLIT_BY_STORE_FIELD = "NULL" # Si no aplica el campo para el split
GENERATION_SPLIT_BY_STORE_FIELD = "NULL"
# GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL" # Si no aplica el campo para el split
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "pdf"
BUCKET_ID = "1" # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/HI22/HI22mes-acum"
LIST_TABLE_COD = [
    "DATE_LOAD",
    "DATE_MONTH_END",
    "DATE_YEAR_START",
    "TB_PAGE",
    "TB_REGION",
    "TB_REGION_SECTION",
    "TB_REGION_SUBSECTION",
    "TB_STORE",
    "TB_STORE_SECTION",
    "TB_STORE_SUBSECTION",
    "TB_SUBSECTION",
    "TB_TOTAL",
    "TB_TOTAL_SECTION",
    "TB_TOTAL_SUBSECTION"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD,
    f"{PATH_SQL_FILE}/DATE_MONTH_END.sql",
    f"{PATH_SQL_FILE}/DATE_YEAR_START.sql",
    f"{PATH_SQL_FILE}/TB_PAGE.sql",
    f"{PATH_SQL_FILE}/TB_REGION.sql",
    f"{PATH_SQL_FILE}/TB_REGION_SECTION.sql",
    f"{PATH_SQL_FILE}/TB_REGION_SUBSECTION.sql",
    f"{PATH_SQL_FILE}/TB_STORE.sql",
    f"{PATH_SQL_FILE}/TB_STORE_SECTION.sql",
    f"{PATH_SQL_FILE}/TB_STORE_SUBSECTION.sql",
    f"{PATH_SQL_FILE}/TB_SUBSECTION.sql",
    f"{PATH_SQL_FILE}/TB_TOTAL.sql",
    f"{PATH_SQL_FILE}/TB_TOTAL_SECTION.sql",
    f"{PATH_SQL_FILE}/TB_TOTAL_SUBSECTION.sql",
]
LIST_TYPE_SQL = [
    "SCALAR",
    "SCALAR",
    "SCALAR",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE",
    "TABLE"
]
# LIST_STORE_FILTER = [] # Si no hay que aplicar el filtro sobre almacén
LIST_STORE_FILTER = [
    "", 
]

DAG_ID = "kiosco_output_autoexport_bq_web_hi22-acum_reprocess"
TAGS = "['kiosco','output','autoexport', 'hi22']"
# # Programación diaria
# START_DATE = "2023, 7, 19, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
# SCHEDULE_INTERVAL = "None" 
# AUTOEXPORT_DATE_DATA = "dag_run.execution_date.strftime('%Y-%m-%d')"
# Programación semanal los lunes
# START_DATE = "2023, 7, 10, 0, 0" # Esta fecha debe ser el lunes de esta semana si queremos que se ejecute el lunes de la semana siguiente. En otro caso poner el lunes de la semana anterior
# SCHEDULE_INTERVAL = "45 8 * * 1"
# AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+6)).strftime('%Y-%m-%d')"
# # Programación mensual los 1 de cada mes
# START_DATE = "2023, 7, 1, 0, 0" # Esta fecha debe ser el 1 del mes actual si queremos que se ejecute por primera vez el mes siguiente
# SCHEDULE_INTERVAL = "45 8 1 * *"
# AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d')"
# Programación a demanda
START_DATE = "2023, 7, 19, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = None 
AUTOEXPORT_DATE_DATA = "dag_run.conf['date_data']"