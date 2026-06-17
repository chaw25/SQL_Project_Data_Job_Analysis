# SQL Data Analyst Job Market Analysis

## Introduction

This project explores the Data Analyst job market using SQL to analyze job postings, salaries, and skill requirements. The goal is to identify the highest-paying Data Analyst roles, the most in-demand skills, the highest-paying skills, and the optimal skills that provide both strong demand and competitive salaries.

For SQL queries, check out the [project_sql folder](/project_sql/).

## Background

This project analyzes real-world job posting data to answer the following questions:

1. What are the top-paying Data Analyst jobs?
2. What skills are required for the top-paying Data Analyst jobs?
3. What are the most in-demand skills for Data Analysts?
4. What are the highest-paying skills for Data Analysts?
5. What are the most optimal skills to learn based on both demand and salary?

## Tools I Used

- **SQL** – Used to query, filter, aggregate, and analyze job market data.
- **PostgreSQL** – Database management system used to store and query the dataset.
- **Visual Studio Code (VS Code)** – Used for writing and managing SQL scripts.
- **Git & GitHub** – Used for version control and project documentation.

## The Analysis

### 1. Top-Paying Data Analyst Jobs

Identified the highest-paying remote Data Analyst positions by filtering job postings with available salary information and ranking them by average annual salary.

Key Findings

- Top salaries exceeded $250,000 annually.
- Senior and leadership positions such as Principal Data Analyst and Associate Director of Data Insights offered the highest compensation.
- Many high-paying opportunities were available remotely.

```sql
SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst'
    AND job_location = 'Anywhere'
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT
    10;
```

![Top Paying Roles](assets\top_paying_data_analyst_roles.png) **Bar graph visualization the top 10 salaries for data analysts(ChatGPT generated this image from my sql query result)**

### 2. Skills Required for Top-Paying Data Analyst Jobs

Analyzed the skills associated with the top 10 highest-paying Data Analyst positions.

Key Findings

- SQL appeared in 8 jobs.
- Python appeared in 7 jobs.
- Tableau appeared in 6 jobs.
- Other common skills included R, Excel, Pandas, Snowflake, Azure, and AWS.

Insight: High-paying Data Analyst roles require a combination of data querying, programming, visualization, and cloud platform expertise.

```sql
WITH
    top_paying_jobs AS (
        SELECT
            job_id,
            job_title,
            salary_year_avg,
            name AS company_name
        FROM
            job_postings_fact
            LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
        WHERE
            job_title_short = 'Data Analyst'
            AND job_location = 'Anywhere'
            AND salary_year_avg IS NOT NULL
        ORDER BY
            salary_year_avg DESC
        LIMIT
            10
    )
SELECT
    top_paying_jobs.*,
    skills_dim.skill_id,
    skills_dim.skills
FROM
    top_paying_jobs
    INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    top_paying_jobs.salary_year_avg DESC;
```

**The chart below highlights the most frequently requested skills among the top-paying Data Analyst positions.**

![Top Paying Job Skills](assets/top_paying_job_skills_chart.png)

### 3. Most In-Demand Skills

Determined which skills appeared most frequently across Data Analyst job postings.

Key Findings

- SQL was the most demanded skill.
- Excel, Python, Tableau, and Power BI consistently appeared across many job postings.

Insight: Core analytics and visualization skills remain essential for Data Analyst roles.

```sql
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM
    job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT
    5;
```

| skills   | demand_count |
| -------- | ------------ |
| sql      | 92628        |
| excel    | 67031        |
| python   | 57326        |
| tableau  | 46554        |
| power bi | 39468        |

### 4. Top-Paying Skills

Calculated the average salary associated with each skill.

Key Findings

- Specialized skills such as SVN, Solidity, and Couchbase were associated with the highest salaries.
- Machine learning and AI-related technologies such as PyTorch, TensorFlow, Hugging Face, and DataRobot commanded strong salaries.
- Cloud and DevOps tools such as Terraform, Ansible, Puppet, and GitLab also appeared among the highest-paying skills.

Insight: Organizations are increasingly rewarding professionals who possess expertise beyond traditional analytics.

```sql
SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM
    job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT
    10;
```

| Skill     | Average Salary |
| --------- | -------------: |
| SVN       |       $400,000 |
| Solidity  |       $179,000 |
| Couchbase |       $160,515 |
| DataRobot |       $155,486 |
| Golang    |       $155,000 |
| MXNet     |       $149,000 |
| dplyr     |       $147,633 |
| VMware    |       $147,500 |
| Terraform |       $146,734 |
| Twilio    |       $138,500 |

### 5. Optimal Skills (High Demand + High Salary)

Combined demand and salary data to identify skills that offer both strong job opportunities and competitive compensation.

Key Findings

- SQL, Python, Tableau, and cloud-related technologies provided the strongest balance of demand and salary.
- Analysts with technical skills extending into data engineering and cloud platforms were more competitive in the market

```sql
SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM
    job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills_dim.skill_id,
    skills_dim.skills
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT
    5;
```

| Skill   | Demand Count | Average Salary |
| ------- | -----------: | -------------: |
| SQL     |          398 |        $97,237 |
| Excel   |          256 |        $87,288 |
| Python  |          236 |       $101,397 |
| Tableau |          230 |        $99,288 |
| R       |          148 |       $100,499 |

## What I Learned

Through this project, I strengthened my SQL skills by working with:

- Joins (INNER JOIN, LEFT JOIN)
- Common Table Expressions (CTEs)
- Aggregations (COUNT, AVG)
- Grouping and sorting data
- Filtering datasets using multiple conditions
- Analyzing many-to-many relationships between jobs and skills
- Writing efficient SQL queries to answer business questions

I also gained valuable insights into the current Data Analyst job market and the skills that employers value most.

## Conclusions

This analysis shows that SQL remains the foundation of Data Analyst roles, while Python and Tableau continue to be highly sought-after skills. The highest-paying opportunities increasingly require knowledge of cloud technologies, machine learning frameworks, and data engineering tools.

### Closing Thoughts

This project allowed me to apply SQL skills to analyze real-world job market data and answer meaningful business questions about Data Analyst careers. Through this analysis, I explored salary trends, in-demand skills, and the relationship between skill demand and earning potential.

Beyond the insights gained, the project strengthened my understanding of SQL concepts such as joins, aggregations, CTEs, and data analysis techniques. It also highlighted the growing importance of technical skills such as SQL, Python, Tableau, and cloud technologies in today's data analytics landscape.

Overall, this project was a valuable learning experience that improved both my technical skills and my ability to transform raw data into actionable insights.

### Project Note

This project was inspired by and completed alongside the SQL Data Analytics course by Luke Barousse. I used the project as an opportunity to strengthen my SQL skills and build a portfolio project that demonstrates data querying, analysis, and insight generation using real-world job market data.
