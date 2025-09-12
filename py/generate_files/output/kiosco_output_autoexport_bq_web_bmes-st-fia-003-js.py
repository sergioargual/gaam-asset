import pendulum
from datetime import datetime

from airflow import DAG
from airflow.operators.dummy import DummyOperator

from common.config import get_default_args
from common.monitor import insert_tasklog
from common.operators.autoexport import AutoExportExecuteTaskOperator


default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
default_args["start_date"] = datetime(2023, 7, 1, 0, 0, tzinfo=local_tz)
with DAG(
    'kiosco_output_autoexport_bq_web_bmes-st-fia-003-js', 
    default_args=default_args, 
    schedule_interval='45 8 1 * *', 
    tags=['kiosco','output','autoexport', 'bmes-st-fia-003'], 
    catchup=False,
    on_failure_callback=insert_tasklog,
    on_success_callback=insert_tasklog
) as dag:

    start_block = DummyOperator(task_id="start_block")

    end_block = DummyOperator(task_id="end_block")
    run_autoexport_task_1 = AutoExportExecuteTaskOperator(
            task_id="run_autoexport_task_1", 
            gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
            http_conn_id="http_autoexport_api",
            autoexport_task_id=3000, 
            autoexport_date_data="{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d') }}"
        )
    run_autoexport_task_2 = AutoExportExecuteTaskOperator(
            task_id="run_autoexport_task_2", 
            gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
            http_conn_id="http_autoexport_api",
            autoexport_task_id=3001, 
            autoexport_date_data="{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d') }}"
        )
    run_autoexport_task_3 = AutoExportExecuteTaskOperator(
            task_id="run_autoexport_task_3", 
            gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
            http_conn_id="http_autoexport_api",
            autoexport_task_id=3002, 
            autoexport_date_data="{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(months=+1) + macros.dateutil.relativedelta.relativedelta(days=-1)).strftime('%Y-%m-%d') }}"
        )
    start_block >> [run_autoexport_task_1, run_autoexport_task_2, run_autoexport_task_3] >> end_block