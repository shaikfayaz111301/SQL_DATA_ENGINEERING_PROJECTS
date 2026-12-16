/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus on Data Engineer positions in India (job_location ILIKE '%India%') OR remote positions (job_work_from_home = TRUE) with specified annual salaries (salary_year_avg IS NOT NULL).
- Why? This approach highlights skills that balance market demand and financial reward, weighting core skills appropriately rather than letting rare, outlier skills distort the results.
*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 2) AS ln_demand_count,
    ROUND(MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)), 2) AS optimal_score
FROM
    job_postings_fact AS jpf
INNER JOIN
    skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN
    skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
    AND (
        jpf.job_location ILIKE '%India%'
        OR jpf.job_work_from_home = TRUE
    )
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.*) > 100
ORDER BY
    optimal_score DESC
LIMIT 25;


/*
Here's the breakdown of the most optimal skills for Data Engineers (India or remote roles with > 100 postings):
- Python leads the optimal_score ranking (~979,938.40) with a $135,500.0 median salary and strong demand volume (ln_demand_count ~7.23), making it a top all-around priority
- Terraform ranks second (~977,629.90), pairing a high $184,000.0 median salary with steady demand (ln_demand_count ~5.31)
- Core data and cloud foundations—including AWS (~922,313.73, $135,000.0 median), SQL (~919,257.16, $127,250.0 median), Airflow (~895,774.07, $147,500.0 median), Spark (~870,882.62, $140,000.0 median), Kafka (~853,887.30, $145,000.0 median), and Snowflake (~837,342.29, $135,500.0 median)—all sit near the top by balancing strong pay with broad hiring demand
- Using LN(COUNT(jpf.*)) weights demand smoothly so high-volume core skills and high-paying specialized tools are both evaluated fairly without letting extreme counts or tiny samples overwhelm the score

Key takeaways:
- Combining median salary with log-scaled demand surfaces skills that are both practical to get hired for and well-compensated
- Filtering for COUNT(jpf.*) > 100 keeps the optimal ranking focused on skills with meaningful market presence
┌────────────┬───────────────┬───┬────────────────────┬───────────────────┐
│   skills   │ median_salary │ … │  ln_demand_count   │   optimal_score   │
│  varchar   │    double     │ … │       double       │      double       │
├────────────┼───────────────┼───┼────────────────────┼───────────────────┤
│ python     │      135500.0 │ … │  7.232010331664759 │ 979937.3999405748 │
│ terraform  │      184000.0 │ … │  5.313205979041787 │ 977629.9001436889 │
│ aws        │      135000.0 │ … │  6.831953565565855 │ 922313.7313513904 │
│ sql        │      127250.0 │ … │   7.22402480828583 │ 919257.1568543719 │
│ spark      │      140000.0 │ … │  6.461468176353717 │ 904605.5446895204 │
│ airflow    │      147500.0 │ … │  6.073044534100405 │ 895774.0687798097 │
│ kafka      │      145000.0 │ … │ 5.8888779583328805 │ 853887.3039582677 │
│ snowflake  │      135000.0 │ … │  6.202535517187923 │ 837342.2948203696 │
│ java       │      135000.0 │ … │  5.963579343618446 │ 805083.2113884902 │
│ azure      │      125000.0 │ … │  6.419994928147142 │ 802499.3660183927 │
│ scala      │      135000.0 │ … │  5.752572638825633 │ 776597.3062414605 │
│ git        │      140000.0 │ … │ 5.5254529391317835 │ 773563.4114784497 │
│ kubernetes │      147500.0 │ … │  5.181783550292085 │ 764313.0736680826 │
│ nosql      │      134415.0 │ … │  5.572154032177765 │ 748981.0842351742 │
│ hadoop     │      130750.0 │ … │   5.71042701737487 │ 746638.3325217642 │
│ databricks │      127600.0 │ … │   5.82600010738045 │ 743397.6137017454 │
│ redshift   │      129075.0 │ … │  5.749392985908253 │ 742102.8996561078 │
│ gcp        │      135000.0 │ … │  5.484796933490655 │ 740447.5860212384 │
│ r          │      140000.0 │ … │  5.267858159063328 │  737500.142268866 │
│ pyspark    │      140000.0 │ … │  5.262690188904886 │  736776.626446684 │
│ mongodb    │      135000.0 │ … │  5.236441962829949 │ 706919.6649820431 │
│ docker     │      135000.0 │ … │ 5.1647859739235145 │ 697246.1064796745 │
│ go         │      140000.0 │ … │  4.820281565605037 │ 674839.4191847052 │
│ github     │      134708.0 │ … │  4.983606621708336 │ 671329.1889937758 │
│ pandas     │      140000.0 │ … │  4.727387818712341 │ 661834.2946197278 │
└────────────┴───────────────┴───┴────────────────────┴───────────────────┘




*/