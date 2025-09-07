UPDATE public.task_instance 
SET generation_message = 'Fichero vacio',"generated"=false, is_empty=true, with_error=false 
WHERE generation_message is NULL and "generated"=false and is_empty is NULL and with_error is NULL;