import pendulum
from datetime import datetime

from airflow import DAG
from airflow.operators.dummy import DummyOperator
from airflow.models import Variable

from common.config import get_default_args
from common.monitor import insert_tasklog
from common.operators.autoexport import AutoExportExecuteTaskOperator

from airflow.contrib.sensors.gcs_sensor import GoogleCloudStorageObjectSensor
from airflow.providers.google.cloud.transfers.gcs_to_gcs import GCSToGCSOperator


default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
date_time_now=pendulum.now(local_tz) ## acceder al principio del intervalo de la ejecución del dag
default_args["start_date"] = datetime(2023, 7, 31, 0, 0, tzinfo=local_tz)

def get_source_bucket() -> dict:

    source_bucket = Variable.get("source_bucket", deserialize_json=True)
    return source_bucket #'lz-bmes-pre-kiosco-processed'

def get_destination_bucket() -> dict:

    destination_bucket = Variable.get("destination_bucket", deserialize_json=True)
    return destination_bucket #'lz-bmes-pre-kiosco-raw-nprinting'

source_bucket=get_source_bucket()
source_file="hi42omnicanal-{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+1)).strftime('%Y-%m-%d') }}.pdf"
source_file_path=f"hi42/{source_file}"

destination_bucket=get_destination_bucket()
destination_file="RPhi42omnicanal_DT{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+1)).strftime('%Y-%m-%d') }}.pdf"
destination_file_path=f"{destination_file}"

with DAG(
    'kiosco_output_autoexport_bq_web_hi42', 
    default_args=default_args, 
    schedule_interval='0 8 * * *', 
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
            autoexport_task_id=18, 
            autoexport_date_data="{{ dag_run.execution_date.strftime('%Y-%m-%d') }}"
        )
    
    run_autoexport_task_2 = AutoExportExecuteTaskOperator(
            task_id="run_autoexport_task_2", 
            gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
            http_conn_id="http_autoexport_api",
            autoexport_task_id=1, 
            autoexport_date_data="{{ dag_run.execution_date.strftime('%Y-%m-%d') }}"
        )
    
    wait_to_file = GoogleCloudStorageObjectSensor(
        task_id='wait_to_file',
        bucket=source_bucket,
        object=source_file_path,
        google_cloud_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
        delegate_to=None,
        mode="reschedule",
        poke_interval=60 * 10,  # Espera 5 minutos entre intentos
        timeout=60 * 60  # Lo intenta durante 1 hora
    )
    
    copy_single_file = GCSToGCSOperator(
        task_id='copy_single_file',
        source_bucket=source_bucket,
        source_objects=[source_file_path],
        destination_bucket=destination_bucket,
        destination_object=destination_file_path,
        replace=True,
        gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices"
    )

    start_block >> [run_autoexport_task_1, run_autoexport_task_2] >> end_block >> wait_to_file >> copy_single_file