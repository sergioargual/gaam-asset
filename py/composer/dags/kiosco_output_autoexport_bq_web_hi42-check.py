import pendulum
from datetime import datetime

from airflow import DAG
from airflow.operators.dummy import DummyOperator

from common.config import get_default_args
from common.monitor import insert_tasklog
from common.operators.autoexport import AutoExportExecuteTaskOperator

from airflow.contrib.sensors.gcs_sensor import GoogleCloudStorageObjectSensor
from airflow.contrib.sensors.gcs_sensor import GoogleCloudStorageObjectUpdatedSensor
from airflow.providers.google.cloud.transfers.gcs_to_gcs import GCSToGCSOperator


default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
date_time_now=pendulum.now(local_tz) ## acceder al principio del intervalo de la ejecución del dag
default_args["start_date"] = datetime(2023, 7, 31, 0, 0, tzinfo=local_tz)

source_bucket='lz-bmes-pre-kiosco-processed'
source_file="hi42omnicanal-{{ (dag_run.execution_date).strftime('%Y-%m-%d') }}.pdf"
source_file_path=f"hi42/{source_file}"

destination_bucket='lz-bmes-pre-kiosco-raw-nprinting'
destination_file="RPhi42omnicanal_DT{{ (dag_run.execution_date).strftime('%Y-%m-%d') }}.pdf"
destination_file_path=f"{destination_file}"
with DAG(
    'kiosco_output_autoexport_bq_web_hi42_check', 
    default_args=default_args, 
    schedule_interval=None, 
    tags=['kiosco','output','autoexport', 'hi42'], 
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
            autoexport_task_id=2036, 
            autoexport_date_data="{{ dag_run.conf['date_data'] }}"
        )
    

    start_block >> run_autoexport_task_1 >> end_block