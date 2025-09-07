UPDATE public.task_instance 
SET "generated"=false, is_empty=false, with_error=true 
WHERE "generated" = false and is_empty is null and with_error is null and generation_message is not null;