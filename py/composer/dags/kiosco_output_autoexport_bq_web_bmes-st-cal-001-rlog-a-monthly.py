from airflow import DAG
from airflow.utils.dates import days_ago

from common.operators.autoexport import AutoExportExecuteTaskOperator


import pendulum
from datetime import datetime
from common.config import get_default_args
from common.monitor import insert_tasklog


default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
default_args["start_date"] = datetime(2023, 9, 1, 0, 0, tzinfo=local_tz)

with DAG(
    'kiosco_output_autoexport_bq_web_bmes-st-cal-001-rlog-a-monthly', 
    default_args=default_args, 
    schedule_interval="45 8 1 * *", 
    tags=['kiosco','output','autoexport', 'bmes-st-cal-001'], 
    catchup=False,
    on_failure_callback=insert_tasklog,
    on_success_callback=insert_tasklog
) as dag:

    test_runtask = AutoExportExecuteTaskOperator(
        task_id="run_task", 
        gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
        http_conn_id="http_autoexport_api",
        autoexport_task_id=9, 
        autoexport_date_data="{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d') }}"
    )
    