UPDATE public.task 
SET generation_full=true, generation_split_by_store_sector=false
WHERE generation_full=true and generation_split_by_store_sector=true;
