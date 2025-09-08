import pendulum
from datetime import datetime
from pathlib import Path

from airflow import DAG
from airflow.configuration import conf
from airflow.hooks.base import BaseHook
from airflow.operators.dummy import DummyOperator
from airflow.operators.python import (PythonOperator, BranchPythonOperator)

from common.config import get_default_args
from common.monitor import insert_tasklog
from common.bigquery import retrieveSqlToDataFrame
from common.operators.autoexport import AutoExportExecuteTaskOperator


# date_data = "{{ (dag_run.start_date + macros.dateutil.relativedelta.relativedelta(days=+1)).strftime('%Y-%m-%d') }}"
date_data = "{{ dag_run.start_date.strftime('%Y-%m-%d') }}"
sql_stores = f"SELECT DISTINCT 1 FROM DictionaryBmes.TD018_DICC_STORE WHERE DATE_OPENING = '{date_data}'"
home_path = Path(conf.get("core", "dags_folder")).parent.absolute() 


def list_stores(sql, gcp_conn_id, ti): 
    conn = BaseHook.get_connection(gcp_conn_id)
    credential_file = conn.extra_dejson['extra__google_cloud_platform__key_path']
    df = retrieveSqlToDataFrame(sql, credential_file)
    ti.xcom_push(key='list_stores', value=df.shape[0])


def check_if_stores(ti):
    list_stores = ti.xcom_pull(key=f'list_stores', task_ids=[f'list_stores'])[0]
    if list_stores == 0:
        return 'end_no_stores'
    else:
        return 'run_autoexport_task_1'
    

default_args = get_default_args()
local_tz = pendulum.timezone("Europe/Madrid")
default_args["start_date"] = datetime(2023, 11, 20, 0, 0, tzinfo=local_tz)
with DAG(
    'kiosco_output_autoexport_bq_web_bmcl-etatflash-hourly', 
    default_args=default_args, 
    schedule_interval='10 8-23 * * *', 
    tags=['kiosco','output','autoexport', 'bmcl-etatflash'], 
    catchup=False,
    on_failure_callback=insert_tasklog,
    on_success_callback=insert_tasklog
) as dag:

    start_block = DummyOperator(task_id="start_block")

    end_no_stores = DummyOperator(task_id="end_no_stores")

    list_stores = PythonOperator(
        task_id="list_stores",
        python_callable=list_stores, 
        op_kwargs={
            "gcp_conn_id": "sa_lz-bmes-prod-datalake_kpiservices", 
            "sql": sql_stores
        }
    )

    check_if_stores = BranchPythonOperator(
        task_id='check_if_stores',
        python_callable=check_if_stores
    )

    run_autoexport_task_1 = AutoExportExecuteTaskOperator(
        task_id="run_autoexport_task_1", 
        gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
        http_conn_id="http_autoexport_api",
        autoexport_task_id=3027, 
        autoexport_date_data=date_data
    )

    start_block >> list_stores >> check_if_stores >> [run_autoexport_task_1, end_no_stores]
    