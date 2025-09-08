from airflow import DAG
from airflow.utils.dates import days_ago

from common.operators.autoexport import AutoExportExecuteTaskOperator

default_args = {
    'owner': 'DataOffice',
    'depends_on_past': False,
    'start_date': days_ago(1),
    'email': ['support@kpiservices.es'],
    'email_on_failure': True,
    'email_on_retry': False
}

with DAG(
    'kiosco_output_autoexport_bq_web_bmes-st-dis-003-js-a', 
    default_args=default_args, 
    schedule_interval="0 5 * * *", 
    tags=['kiosco','output','autoexport'], 
    catchup=False
) as dag:

    test_runtask = AutoExportExecuteTaskOperator(
        task_id="run_task", 
        gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
        http_conn_id="http_autoexport_api",
        autoexport_task_id=36, 
        autoexport_date_data="{{ dag_run.execution_date.strftime('%Y-%m-%d')}}"
    )
    