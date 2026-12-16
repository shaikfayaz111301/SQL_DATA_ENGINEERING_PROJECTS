/*
Question: What are the most in-demand skills for Data Engineers in remote roles or in India?
- Identify the top 10 in-demand skills for Data Engineers
- Focus on remote job postings (job_work_from_home = TRUE) OR job postings in India (job_country = 'India')
- Why? Helps highlight the highest-demand technical skills across remote opportunities and the Indian data engineering job market
*/
select 
 sd.skills,
 count(jpf.*) as demmand_count
From 
  job_postings_fact as jpf
INNER JOIN 
   skills_job_dim as sjd 
ON 
   jpf.job_id=sjd.Job_id
INNER JOIN
   skills_dim as sd 
ON
   sjd.skill_id=sd.skill_id
WHERE 
   jpf.job_title_short ='Data Engineer'
   AND (jpf.job_work_from_home = True 
       OR
       jpf.job_location ILIKE '%India%')
GROUP BY
   sd.skills
ORDER BY
   demmand_count desc
LIMIT 10;

/*
Here's the breakdown of the most demanded skills for Data Engineers (Remote OR in India):
- Core query and scripting languages lead the rankings, showing that strong SQL and Python fundamentals are essential across both remote and India-based roles.
- Cloud platforms and modern data warehouse/lakehouse tools sit prominently near the top, reflecting high demand for cloud infrastructure and scalable pipelines.
- Distributed processing, streaming, and orchestration/programming tools round out the top 10 for handling large-scale data workflows.

Key takeaways:
- SQL and Python are the non-negotiable baseline skills to master first
- Cloud and big data ecosystem tools carry strong weight in both remote and Indian hiring markets
- Grouping OR conditions inside parentheses ensures role and location logic stay accurate


┌────────────┬───────────────┐
│   skills   │ demmand_count │
│  varchar   │     int64     │
├────────────┼───────────────┤
│ sql        │         56470 │
│ python     │         53528 │
│ aws        │         33336 │
│ azure      │         28979 │
│ spark      │         27236 │
│ airflow    │         16795 │
│ databricks │         16591 │
│ snowflake  │         16318 │
│ java       │         15102 │
│ scala      │         13651 │
└────────────┴───────────────┘

  */