UPDATE public.task_instance 
SET is_empty=false, with_error=false 
WHERE "generated" = true and generation_message = 'Se ha generado correctamente' and is_empty is null and with_error is null;
