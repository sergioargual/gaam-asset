import math

# ****************** GENERAL ******************
STORE_MIN = 2
STORE_MAX = 37
TEMPLATE_FOLDER="templates"
TEMPLATE_TASK_INSERT_FILE = f"{TEMPLATE_FOLDER}/task_insert.sql"
TEMPLATE_TASK_SQL_INSERT = f"{TEMPLATE_FOLDER}/task_sql_insert.sql"
TEMPLATE_TASK_SQL_DATE_LOAD = f"{TEMPLATE_FOLDER}/task_sql_date_load.sql"
TEMPLATE_DAG_FILE = f"{TEMPLATE_FOLDER}/dag.py"
TEMPLATE_DAG_OPERATOR=f"{TEMPLATE_FOLDER}/operator.py"
PATH_OUTPUT = "output"
TEMPLATE_DAG_TASK_NAME="run_autoexport_task"
# *****************************************************

# ****************** PARAMETRIZACIÓN ******************
import config.OMES_ST_DIS_006 as task
# *****************************************************

with open(TEMPLATE_TASK_INSERT_FILE, mode="r") as f:
        template_task_insert = f.read()

with open(TEMPLATE_TASK_SQL_INSERT, mode="r") as f:
        template_task_sql_insert = f.read()

with open(TEMPLATE_TASK_SQL_DATE_LOAD, mode="r") as f:
        template_task_sql_date_load = f.read()

with open(TEMPLATE_DAG_FILE, mode="r") as f:
        template_dag = f.read()

with open(TEMPLATE_DAG_OPERATOR, mode="r") as f:
        template_operator = f.read()



def generate():
    print("Inicio generación...")

    # Ajustamos el número de splits en función de los datos que tenemos. Quizás se haga un split de menos o de más
    num_elementos = (STORE_MAX - STORE_MIN + 1)
    almacenes_por_bloque = int(round(num_elementos / task.NUM_SPLIT, 0))
    num_bloques = math.floor(num_elementos / almacenes_por_bloque)
    if task.NUM_SPLIT != num_bloques: 
         print(f"Ajustado el número de split original de {task.NUM_SPLIT} a {num_bloques} bloques...")

    dag = template_dag.replace("#dag_id#", f"'{task.DAG_ID}'")
    dag = dag.replace("#start_date#", task.START_DATE)
    dag = dag.replace("#schedule_interval#", f"'{task.SCHEDULE_INTERVAL}'")
    dag = dag.replace("#tags#", task.TAGS)

    list_dag_task = []
    list_task_id = []
    list_task = []
    list_task_sql = []

    for bloque in range(1, num_bloques+1): 
        print(f"Inicio bloque {bloque} de {num_bloques}...")
    
        task_id = task.TASK_ID_INIT + (bloque - 1)
        list_task_id.append(str(task_id))
        task_insert = template_task_insert.replace("#task_id#", str(task_id))
        task_insert = task_insert.replace("#task_name#", f"'{task.TASK_NAME}_{bloque}'")
        task_insert = task_insert.replace("#filename_template#", f"'{task.FILENAME_TEMPLATE}'")
        task_insert = task_insert.replace("#generation_full#", task.GENERATION_FULL)
        task_insert = task_insert.replace("#generation_split_by_store#", task.GENERATION_SPLIT_BY_STORE)
        task_insert = task_insert.replace("#generation_split_by_store_field#", f"'{task.GENERATION_SPLIT_BY_STORE_FIELD}'" if task.GENERATION_SPLIT_BY_STORE_FIELD != "NULL" else "NULL")
        task_insert = task_insert.replace("#generation_split_by_store_sector#", task.GENERATION_SPLIT_BY_STORE_SECTOR)
        task_insert = task_insert.replace("#generation_split_by_sector#", task.GENERATION_SPLIT_BY_SECTOR)
        task_insert = task_insert.replace("#generation_split_by_sector_field#", f"'{task.GENERATION_SPLIT_BY_SECTOR_FIELD}'" if task.GENERATION_SPLIT_BY_SECTOR_FIELD != "NULL" else "NULL")
        task_insert = task_insert.replace("#export_format#", f"'{task.EXPORT_FORMAT}'")
        task_insert = task_insert.replace("#bucket_id#", str(task.BUCKET_ID))
        list_task.append(task_insert)

        for index, table_cod in enumerate(task.LIST_TABLE_COD): 
            item = template_task_sql_insert.replace("#task_id#", str(task_id))
            item = item.replace("#table_cod#", f"'{table_cod}'")

            with open(task.LIST_TABLE_SQL_FILE[index], mode="r") as f:
                sql = f.read()
            
            sql = sql.replace("'", "''")

            if num_bloques > 1 and len(task.LIST_STORE_FILTER) > 0 and task.LIST_STORE_FILTER[index] != "":
                almacen_ini = STORE_MIN + (almacenes_por_bloque * (bloque - 1))
                almacen_fin = almacen_ini + almacenes_por_bloque - 1
                if bloque != num_bloques: 
                    store_filter = "AND " + task.LIST_STORE_FILTER[index] + f" BETWEEN {almacen_ini} AND {almacen_fin}"
                else:
                    store_filter = "AND " + task.LIST_STORE_FILTER[index] + f" >= {almacen_ini}"

                sql = sql.replace("#STORE_FILTER#", store_filter)
            else:
                 sql = sql.replace("#STORE_FILTER#", "AND 1=1")

            item = item.replace("#table_sql#", f"'{sql}'")
            item = item.replace("#type_sql#", f"'{task.LIST_TYPE_SQL[index]}'")

            list_task_sql.append(item)
        
        task_name = f"{TEMPLATE_DAG_TASK_NAME}_{bloque}"
        operator = template_operator.replace("#task_name#", task_name)
        operator = operator.replace("#task_id#", str(task_id))
        operator = operator.replace("#autoexport_date_data#", task.AUTOEXPORT_DATE_DATA)

        dag = dag + "\r\n" + operator
        list_dag_task.append(task_name)

        print(f"Fin bloque {bloque} de {num_bloques}...")

    sql = f"DELETE FROM task WHERE task_id IN ({', '.join(list_task_id)});"
    list_task.insert(0, sql)
    sql = f"DELETE FROM task_sql WHERE task_id IN ({', '.join(list_task_id)});"
    list_task_sql.insert(0, sql)

    dag = dag + "\r\n    start_block >> [" + ", ".join(list_dag_task) + "] >> end_block"

    with open(f"{PATH_OUTPUT}/{task.TASK_NAME}_task.sql", mode="w") as f:
        for sql in list_task: 
            f.write(sql + "\r\n")

    with open(f"{PATH_OUTPUT}/{task.TASK_NAME}_task_sql.sql", mode="w") as f:
        for sql in list_task_sql: 
            f.write(sql + "\r\n")

    with open(f"{PATH_OUTPUT}/{task.DAG_ID}.py", mode="w") as f:
        f.write(dag)

    print("Fin generación...")


# Just for dev purpose
if __name__ == '__main__':
    generate()
