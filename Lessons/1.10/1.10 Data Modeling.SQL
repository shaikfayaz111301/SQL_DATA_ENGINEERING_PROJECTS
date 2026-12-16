select 
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
from 
    job_postings_fact
LIMIT 10;



        select  *
        from information_schema.columns
        where 
        table_catalog='data_jobs';