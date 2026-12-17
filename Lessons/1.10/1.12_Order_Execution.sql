/*
Find the top 10 companies for posting jobs
They must have >3000 postings
Limit this to only US jobs
*/

SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING COUNT(jpf.job_id) > 3000
ORDER BY posting_count DESC
LIMIT 10;

/*
┌─────────────────────┬───────────────┐
│    company_name     │ posting_count │
│       varchar       │     int64     │
├─────────────────────┼───────────────┤
│ beBee Careers       │         10507 │
│ Capital One         │          5765 │
│ Dice                │          5491 │
│ Booz Allen Hamilton │          4156 │
│ Insight Global      │          3757 │
│ Walmart             │          3391 │
│ Jobs via Dice       │          3312 │
│ SynergisticIT       │          3258 │
└─────────────────────┴───────────────┘

*/