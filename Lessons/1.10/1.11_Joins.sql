
select 
    jpf.job_id,
     jpf.job_title_short,
   jpf.job_location,
  cd.company_id,
  cd.name as company_name
from
   job_postings_fact as jpf
LEFT JOIN 
   company_dim as cd 
ON
   jpf.company_id=cd.company_id
LIMIT 10;


select 
     jpf.job_id,
    jpf.job_title_short,
   jpf.job_location,
  cd.company_id,
  cd.name as company_name
from
   job_postings_fact as jpf
JOIN 
   company_dim as cd 
ON
   jpf.company_id=cd.company_id;


select 
     jpf.job_id,
    jpf.job_title_short,
   jpf.job_location,
  cd.company_id,
  cd.name as company_name
from
   job_postings_fact as jpf
FULL OUTER JOIN 
   company_dim as cd 
ON
   jpf.company_id=cd.company_id;

select 
     jpf.job_id,
    jpf.job_title_short,
   jpf.job_location,
  cd.company_id,
  cd.name as company_name
from
   job_postings_fact as jpf
FULL JOIN 
   company_dim as cd 
ON
   jpf.company_id=cd.company_id;

select *
from 
   skills_job_dim   
   limit 10;
      
select * 
from skills_dim 
limit 10;



select
    jpf.job_id,
   jpf.job_title_short,
   sjd.skill_id
   --sd.skills
from
   job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
   on jpf.job_id=sjd.job_id
limit 10;
----------------------------------    
select
    jpf.job_id,
   jpf.job_title_short,
   sjd.skill_id,
   sd.skills
from
   job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
   on jpf.job_id=sjd.job_id
LEFT JOIN skills_dim as sd
   on sd.skill_id=sjd.skill_id
limit 10;
    
 ----------------------------------
   
select
    jpf.job_id,
   jpf.job_title_short,
   sjd.skill_id,
   sd.skills
from
   job_postings_fact as jpf
INNER JOIN skills_job_dim as sjd
   on jpf.job_id=sjd.job_id
INNER JOIN skills_dim as sd
   on sd.skill_id=sjd.skill_id;
--------------------
/*Find the top 10 companies for posting jobs. 
They must have >3000 postings.*/

select 
    cd.name as company_name,
    count(jpf.*) as job_postings
FROM
    job_postings_fact as jpf
LEFT JOIN 
    company_dim as cd
ON 
    cd.company_id=jpf.company_id
GROUP BY
    cd.name; 
--hiiC:\Users\Fayaz shaik\Documents\SQL_Data_Engineering_projects\Lessons\1.10\1.11_Joins.sql

-----------------------------
/*Find the top 10 companies for posting jobs. 
They must have >3000 postings.
Limit is only us jobs*/

EXPLAIN ANALYZE
select 
   cd.name as company_name,
   count(jpf.*) as posting_count,
From 
   job_postings_fact as jpf
LEFT JOIN
   company_dim as cd
ON
   cd.company_id=jpf.company_id
where
   jpf.job_country='United States'
GROUP BY
   cd.name
HAVING COUNT(jpf.job_id)>3000
ORDER BY posting_count DESC
LIMIT 10;
      
---------------------------------
