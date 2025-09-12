from airflow import DAG
from airflow.utils.dates import days_ago

from common.operators.autoexport import AutoExportExecuteTaskOperator
import pendulum
from datetime import datetime
from common.config import get_default_args

default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
default_args["start_date"] = datetime(2023, 7, 11, 0, 0, tzinfo=local_tz)


with DAG(
    'kiosco_output_autoexport_bq_web_bmes-st-fia-001-rlog-a', 
    default_args=default_args, 
    schedule_interval="0 8 * * *", 
    tags=['kiosco','output','autoexport'], 
    catchup=False
) as dag:

    test_runtask = AutoExportExecuteTaskOperator(
        task_id="run_task", 
        gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
        http_conn_id="http_autoexport_api",
        autoexport_task_id=32, 
        autoexport_date_data="{{ dag_run.execution_date.strftime('%Y-%m-%d')}}"
    )
    