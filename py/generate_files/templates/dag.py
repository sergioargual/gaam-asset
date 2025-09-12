import pendulum
from datetime import datetime

from airflow import DAG
from airflow.operators.dummy import DummyOperator

from common.config import get_default_args
from common.monitor import insert_tasklog
from common.operators.autoexport import AutoExportExecuteTaskOperator


default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
default_args["start_date"] = datetime(#start_date#, tzinfo=local_tz)
with DAG(
    #dag_id#, 
    default_args=default_args, 
    schedule_interval=#schedule_interval#, 
    tags=#tags#, 
    catchup=False,
    on_failure_callback=insert_tasklog,
    on_success_callback=insert_tasklog
) as dag:

    start_block = DummyOperator(task_id="start_block")

    end_block = DummyOperator(task_id="end_block")