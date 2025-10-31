DROP TABLE IF EXISTS bucket; 

CREATE TABLE public.bucket (
	bucket_id numeric(4) NOT NULL,
	bucket_desc text NULL,
	bucket_path varchar(250) NULL,
	CONSTRAINT bucket_pk PRIMARY KEY (bucket_id)
);