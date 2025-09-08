from generate_files import TEMPLATE_TASK_SQL_DATE_LOAD

NUM_SPLIT = 1 

TASK_ID_INIT = 3027
TASK_NAME = "BMCL-ETATFLASH-HOURLY-DAILY"
FILENAME_TEMPLATE = "bmcl-etatflash.xlsx"
GENERATION_FULL = "true"
GENERATION_SPLIT_BY_STORE = "false"
GENERATION_SPLIT_BY_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_SECTOR = "false"
GENERATION_SPLIT_BY_STORE_FIELD = "NUM_STORE"
GENERATION_SPLIT_BY_SECTOR_FIELD = "NULL"
EXPORT_FORMAT = "pdf"
BUCKET_ID = 3 # STAGING
# BUCKET_ID = 2 # RAW-NPRINTING

PATH_SQL_FILE = "/Repositorio/BMT/BMT-Autoexport/reports/BMCL-ETATFLASH/BMCL-ETATFLASH"
LIST_TABLE_COD = [
    "DATE_LOAD", 
    "TB_SPLIT",  
    "TB_PAGE",
    "TB_TOTAL",
    "DATE_STR"
]
LIST_TABLE_SQL_FILE = [
    TEMPLATE_TASK_SQL_DATE_LOAD, 
    f"{PATH_SQL_FILE}/BMCL-ETATFLASH-SPLIT.sql", 
    f"{PATH_SQL_FILE}/BMCL-ETATFLASH-PAGE.sql",
    f"{PATH_SQL_FILE}/BMCL-ETATFLASH-TOTAL.sql",
    f"{PATH_SQL_FILE}/BMCL-ETATFLASH-DATE.sql"
]
LIST_TYPE_SQL = [
    "SCALAR", 
    "TABLE",
    "TABLE",
    "TABLE",
    "SCALAR"
]
LIST_STORE_FILTER = [
    "", 
    "NUM_STORE",
    "NUM_STORE",
    "NUM_STORE",
    "" 

]

DAG_ID = "kiosco_output_autoexport_bq_web_bmcl-etatflash-hourly-daily"
TAGS = "['kiosco','output','autoexport', 'bmcl-etatflash-hourly-daily']"
# Programación diaria
START_DATE = "2023, 11, 20, 0, 0" # Esta fecha debe ser el día anterior si queremos que se ejecute hoy o la de hoy si queremos que se ejecute por primera vez mañana
SCHEDULE_INTERVAL = "0 6-23 * * *" 
AUTOEXPORT_DATE_DATA = "(dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+1))"
