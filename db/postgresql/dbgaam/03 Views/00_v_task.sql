create or replace view v_task as 
(
	WITH task_web AS
	(
	    SELECT * FROM task_web
	),
	task AS 
	(
	    SELECT * FROM task
	)
	SELECT 
	    task_id, 
	    task_name, 
	    task_description, 
	    task_comments, 
	    task_state_cod, 
	    owner_id, 
	    task_manager_id, 
	    filename_template, 
	    generation_full, 
	    generation_split_by_store, 
	    generation_split_by_store_field, 
	    generation_split_by_store_sector, 
	    generation_split_by_sector, 
	    generation_split_by_sector_field, 
	    export_format, 
	    export_csv_field_delimiter, 
	    export_csv_print_header, 
	    export_compression, 
	    email_subject, 
	    email_message, 
	    email_add_drive_file_link, 
	    email_attach_file, 
	    email_template, 
	    drive_id, 
	    bucket_id, 
	    filename, 
	    job_memory, 
	    job_cpu
	FROM task 
	UNION ALL 
	SELECT 
	    task_id * (-1) as task_id, 
	    task_name, 
	    task_description, 
	    task_comments, 
	    task_state_cod, 
	    owner_id, 
	    task_manager_id, 
	    filename_template, 
	    generation_full, 
	    generation_split_by_store, 
	    generation_split_by_store_field, 
	    generation_split_by_store_sector, 
	    generation_split_by_sector, 
	    generation_split_by_sector_field, 
	    export_format, 
	    export_csv_field_delimiter, 
	    export_csv_print_header, 
	    export_compression, 
	    email_subject, 
	    email_message, 
	    email_add_drive_file_link, 
	    email_attach_file, 
	    email_template, 
	    drive_id, 
	    bucket_id, 
	    filename,
	    null,
	    null
	FROM task_web
)
