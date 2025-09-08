    #task_name# = AutoExportExecuteTaskOperator(
            task_id="#task_name#", 
            gcp_conn_id="sa_lz-bmes-prod-bigdata_kpiservices",
            http_conn_id="http_autoexport_api",
            autoexport_task_id=#task_id#, 
            autoexport_date_data="{{ #autoexport_date_data# }}"
        )