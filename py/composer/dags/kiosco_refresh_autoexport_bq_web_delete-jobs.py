import pendulum
from datetime import datetime

from airflow import DAG
from airflow.operators.dummy import DummyOperator

from common.config import get_default_args
from common.monitor import insert_tasklog
from common.operators.autoexport import AutoExportExecutionsDeleteOperator


default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
default_args["start_date"] = datetime(2023, 7, 24, 0, 0, tzinfo=local_tz)
with DAG(
    'kiosco_refresh_autoexport_bq_web_delete-jobs', 
    default_args=default_args, 
    schedule_interval='0 13 * * *', 
    tags=['kiosco','refresh','autoexport', 'delete'], 
    catchup=False,
    on_failure_callback=insert_tasklog,
    on_success_callback=insert_tasklog
) as dag:

    start_block = DummyOperator(task_id="start_block")

    end_block = DummyOperator(task_id="end_block")

    run_autoexport_task_1 = AutoExportExecutionsDeleteOperator(
            task_id="run_autoexport_task_1", 
            gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
            http_conn_id="http_autoexport_api",
            autoexport_date_data="{{ (dag_run.execution_date).strftime('%Y-%m-%dT%H:%M:%S.%fZ') }}"
        )

    start_block >> [run_autoexport_task_1] >> end_block