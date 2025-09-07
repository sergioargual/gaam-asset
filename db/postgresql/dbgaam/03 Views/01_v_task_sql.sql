create or replace view v_task_sql as 
(
	WITH task_web_sql AS
	(
	    SELECT * FROM task_web_sql
	),
	task_sql AS 
	(
	    SELECT * FROM task_sql
	)
	SELECT 
 		task_id, 
 		table_cod, 
 		table_sql, 
 		type_sql
	FROM task_sql 
	UNION ALL 
	SELECT 
	    task_id * (-1) as task_id, 
 		table_cod, 
 		table_sql, 
 		type_sql
	FROM task_web_sql
)
