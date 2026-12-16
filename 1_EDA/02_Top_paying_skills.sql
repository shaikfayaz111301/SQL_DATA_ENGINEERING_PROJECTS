/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions (job_work_from_home = TRUE) OR positions in India (job_country = 'India' / job_location ILIKE '%India%') with specified salaries
- Include skill frequency to identify both salary and demand
- Why?
  - Helps identify which skills command the highest compensation while also showing how common those skills are, providing a more complete picture for skill development priorities.
  - The median is used instead of the average to reduce the impact of outlier salaries.
*/

select 
   sd.skills,
   MEDIAN(jpf.salary_year_avg) as Median_salary,
   count(jpf.*) as demand_count
From
   job_postings_fact as jpf
INNER JOIN
    skills_job_dim as sjd
    ON
    jpf.job_id=sjd.job_id
INNER JOIN
    skills_dim as sd
    ON
    sjd.skill_id=sd.skill_id
WHERE
    jpf.job_title_short='Data Engineer'
    AND(
    jpf.job_location ILIKE '%India%'
      OR
    jpf.job_work_from_home =True
    )
GROUP BY
  sd.skills
HAVING 
  count(jpf.*)>100
ORDER BY
  Median_salary desc
LIMIT 25;

/*
Here's the breakdown of the highest-paying skills for Data Engineers (Remote or India roles with >100 postings):
- Rust leads the top-paying skills with a $205,000.0 median salary (316 postings)
- Terraform ($184,000.0 median, 5,036 postings) and Golang ($179,500.0 median, 1,127 postings) combine high compensation with strong posting volume
- Other notable skills with solid median pay and active posting counts include:
  - GDPR: $169,615.5 median salary (1,009 postings)
  - GraphQL: $165,000.0 median salary (548 postings)
  - Airflow: $147,500.0 median salary (16,795 postings)
  - Kubernetes: $147,500.0 median salary (7,073 postings)
  - Jenkins: $146,250.0 median salary (4,645 postings)
- Filtering with HAVING count(jpf.*) > 100 removes ultra-low-sample skills while keeping a mix of specialized and core platform skills

Takeaway: Requiring over 100 postings filters out tiny-sample spikes and highlights skills that pair strong compensation with meaningful market demand.

┌────────────┬───────────────┬──────────────┐
│   skills   │ Median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      205000.0 │          316 │
│ terraform  │      184000.0 │         5036 │
│ golang     │      179500.0 │         1127 │
│ gdpr       │      169615.5 │         1009 │
│ graphql    │      165000.0 │          548 │
│ zoom       │      161875.0 │          155 │
│ mongo      │      155526.5 │          562 │
│ crystal    │      154223.5 │          153 │
│ sheets     │      152500.0 │          199 │
│ c          │      151500.0 │          787 │
│ fastapi    │      150000.0 │          338 │
│ css        │      150000.0 │          460 │
│ node       │      150000.0 │          290 │
│ typescript │      150000.0 │          598 │
│ ruby       │      150000.0 │         1100 │
│ jquery     │      150000.0 │          152 │
│ redis      │      148250.0 │         1033 │
│ vmware     │      147596.5 │          197 │
│ airflow    │      147500.0 │        16795 │
│ kubernetes │      147500.0 │         7073 │
│ neo4j      │      147500.0 │          600 │
│ bitbucket  │      147500.0 │         1058 │
│ jupyter    │      147500.0 │          738 │
│ visio      │      146500.0 │          185 │
│ jenkins    │      146250.0 │         4645 │
└────────────┴───────────────┴──────────────┘

*/