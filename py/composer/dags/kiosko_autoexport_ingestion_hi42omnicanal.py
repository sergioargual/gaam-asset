from airflow import DAG

from datetime import datetime, timedelta

from common.config import get_default_args
from common.monitor import insert_tasklog

import pendulum
import os
from pathlib import Path
from airflow import DAG
from airflow.configuration import conf
from airflow.operators.dummy import DummyOperator

from airflow.contrib.sensors.gcs_sensor import GoogleCloudStorageObjectSensor
from airflow.providers.google.cloud.transfers.gcs_to_gcs import GCSToGCSOperator

source_bucket='lz-bmes-pre-kiosco-processed'
source_file="hi42omnicanal-{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+1)).strftime('%Y-%m-%d') }}.pdf"
source_file_path=f"hi42/{source_file}"

destination_bucket='lz-bmes-pre-kiosco-raw-nprinting'
destination_file="RPhi42omnicanal_DT{{ (dag_run.execution_date + macros.dateutil.relativedelta.relativedelta(days=+1)).strftime('%Y-%m-%d') }}.pdf"
destination_file_path=f"{destination_file}"

home_path = Path(conf.get("core", "dags_folder")).parent.absolute()

default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
date_time_now=datetime.now(local_tz)
default_args["start_date"] = datetime(2023, 7, 1, 0, 0, tzinfo=local_tz)

with DAG(
    'kiosko_autoexport_ingestion_hi42omnicanal',
    tags=['kiosco', 'autoexport', 'ingestion', 'hi42omnicanal'],
    default_args=default_args,
    schedule_interval="0 8 * * *",
    catchup=False,
    on_failure_callback=insert_tasklog,
    on_success_callback=insert_tasklog,
)as dag:
    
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
        # last_modified_time=date_time_now,
        replace=True,
        gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices"
    )
    
    wait_to_file >> copy_single_file