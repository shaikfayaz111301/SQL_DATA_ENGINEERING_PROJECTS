
# Exploratory Data Analysis w/ SQL: Job Market Analysis (India & Remote)

![Project 1 Overview](https://github.com/shaikfayaz111301/SQL_DATA_ENGINEERING_PROJECTS/blob/main/Images/PROJECT_1_1_EDA.png?raw=true)  



A SQL project analyzing the Data Engineer job market across **India and remote roles** using real-world job posting data. It demonstrates my ability to **write production-quality analytical SQL, design efficient queries, and turn business questions into data-driven insights**.

---

## Executive Summary

- ✅ **Project scope:** Built **3 analytical queries** that answer key questions about the Data Engineer job market across India and remote opportunities
- ✅ **Data modeling:** Used **multi-table joins** across fact and dimension tables (`job_postings_fact`, `skills_job_dim`, `skills_dim`) to extract insights
- ✅ **Analytics:** Applied **aggregations, median calculations, natural-log scaling, filtering, and sorting** to find top skills by demand, salary, and overall value
- ✅ **Outcomes:** Delivered **actionable insights** on SQL/Python dominance, cloud and orchestration trends, and balanced skill priorities

---

## Problem & Context

As a Data Engineer targeting roles in **India or remote environments**, deciding which tools to prioritize can be overwhelming. High-paying niche skills often appear in only a handful of postings, while widely requested core tools may have lower median salaries.

## Problem & Context

As a Data Engineer targeting roles in **India or remote environments**, deciding which tools to prioritize can be overwhelming. High-paying niche skills often appear in only a handful of postings, while widely requested core tools may have lower median salaries.

The dataset follows a star schema design consisting of:

![DATA WAREHOUSE](https://github.com/shaikfayaz111301/SQL_DATA_ENGINEERING_PROJECTS/blob/main/Images/1_2_Data_Warehouse.png)  

- **Fact Table:** `job_postings_fact` — Central table containing job posting details (job titles, locations, remote status, salaries, and posting dates)
- **Dimension Tables:**
  - `company_dim` — Company information linked to job postings
  - `skills_dim` — Skills catalog containing skill names and types
- **Bridge Table:** `skills_job_dim` — Resolves the many-to-many relationship between job postings and skills

By querying across these interconnected tables for **Data Engineer** postings located in **India (`job_location ILIKE '%India%'`) or Remote (`job_work_from_home = TRUE`)**, this project answers three core questions:
1. **What are the most in-demand skills for Data Engineers?**
2. **What are the highest-paying skills for Data Engineers (with meaningful posting volume)?**
3. **What are the most optimal skills for Data Engineers—balancing both demand and salary?**



---

## Tech Stack

- **Database & Query Engine:** [DuckDB](https://duckdb.org/) & [MotherDuck](https://motherduck.com/) (Cloud Data Warehouse)
- **Language:** SQL (Joins, Aggregations, `MEDIAN`, `LN`, `HAVING`, `ILIKE` pattern filtering)
- **Development Environment:** Visual Studio Code & Windows Terminal / Bash
- **Version Control:** Git & GitHub



## epository Structure

- [01_Top_demanded_skills.sql](01_Top_demanded_skills.sql) — Top 10 most requested skills for Data Engineers (India & Remote)
- [02_Top_paying_skills.sql](02_Top_paying_skills.sql) — Top-paying skills with >100 postings based on median annual salary
- [03_Optimal_skills.sql](03_Optimal_skills.sql) — Composite ranking combining median salary and log-scaled demand
- [DATA.png](DATA.png) — Star schema / project overview diagram

## SQL Skills Demonstrated

### Query Design & Optimization
- **Multi-Table Joins:** `INNER JOIN` operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim` to combine job metadata with skill attributes
- **Complex Filtering:** `WHERE` clauses with pattern matching (`ILIKE '%India%'`) and compound boolean logic (`AND`, `OR`) across role, location, remote status, and salary availability
- **Aggregations:** `COUNT()` and `MEDIAN()` functions for demand metrics and outlier-resistant salary analysis
- **Sorting & Limiting:** `ORDER BY` with `DESC` and `LIMIT` for top-N analysis

### Data Analysis Techniques
- **Grouping:** `GROUP BY` for categorical analysis by skill
- **Mathematical Functions:** `LN()` for natural logarithm transformation to normalize demand metrics
- **Calculated Metrics:** Derived optimal score combining log-transformed demand with median salary
- **HAVING Clause:** Filtering aggregated results to skills with `> 100` postings
- **NULL Handling:** Filtering out incomplete salary records (`salary_year_avg IS NOT NULL`)
