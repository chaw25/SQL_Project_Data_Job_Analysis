-- This is my practice SQL file for the SQL Project Data Job Analysis.
--I will be using this file to practice my SQL skills and
--to test my queries before adding them to the final project files.
SELECT
    *
FROM
    job_postings_fact
LIMIT
    100;

SELECT
    COUNT(job_id) AS job_count_by_month,
    EXTRACT(
        MONTH
        FROM
            job_posted_date
    ) AS month
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY
    month
ORDER BY
    job_count_by_month DESC;

CREATE TABLE
    january_jobs AS
SELECT
    *
FROM
    job_postings_fact
WHERE
    EXTRACT(
        MONTH
        FROM
            job_posted_date
    ) = 1;

CREATE TABLE
    february_jobs AS
SELECT
    *
FROM
    job_postings_fact
WHERE
    EXTRACT(
        MONTH
        FROM
            job_posted_date
    ) = 2;

CREATE TABLE
    march_jobs AS
SELECT
    *
FROM
    job_postings_fact
WHERE
    EXTRACT(
        MONTH
        FROM
            job_posted_date
    ) = 3;

SELECT
    job_posted_date
FROM
    march_jobs;

SELECT
    COUNT(job_id) AS number_of_jobs,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END AS location_category
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY
    location_category;

SELECT
    job_title_short,
    COUNT(job_id) AS count_of_job,
    AVG(salary_year_avg) AS average,
    CASE
        WHEN AVG(salary_year_avg) >= 100000 THEN 'High Income'
        WHEN AVG(salary_year_avg) >= 60000 THEN 'Standard Income'
        ELSE 'Low Income'
    END AS income_type
FROM
    job_postings_fact
WHERE
    salary_year_avg IS NOT NULL
GROUP BY
    job_title_short
ORDER BY
    average DESC;

SELECT
    job_title_short,
    AVG(salary_year_avg) AS avg_salary
FROM
    job_postings_fact
GROUP BY
    job_title_short
HAVING
    AVG(salary_year_avg) > (
        SELECT
            AVG(salary_year_avg)
        FROM
            job_postings_fact
    );

SELECT
    company_id,
    job_no_degree_mention
FROM
    job_postings_fact
WHERE
    job_no_degree_mention = true;

SELECT
    company_id,
    name AS company_name
FROM
    company_dim
WHERE
    company_id IN (
        SELECT
            company_id
        FROM
            job_postings_fact
        WHERE
            job_no_degree_mention = true
        ORDER BY
            company_id
    );

WITH
    company_job_count AS (
        SELECT
            company_id,
            COUNT(job_id) AS total_job_postings
        FROM
            job_postings_fact
        GROUP BY
            company_id
        ORDER BY
            company_id
    )
SELECT
    company_dim.name AS company_name,
    company_job_count.total_job_postings
FROM
    company_dim
    LEFT JOIN company_job_count ON company_job_count.company_id = company_dim.company_id
ORDER BY
    total_job_postings DESC;

WITH
    remote_job_skills AS (
        SELECT
            skill_id,
            COUNT(*) AS skill_count
        FROM
            skills_job_dim AS skills_to_job
            INNER JOIN job_postings_fact AS job_postings ON job_postings.job_id = skills_to_job.job_id
        WHERE
            job_postings.job_location = 'Anywhere'
            AND job_postings.job_title_short = 'Data Analyst'
        GROUP BY
            skill_id
    )
SELECT
    skills.skill_id,
    skills AS skill_name,
    skill_count
FROM
    remote_job_skills
    INNER JOIN skills_dim AS skills ON skills.skill_id = remote_job_skills.skill_id
ORDER BY
    skill_count DESC
LIMIT
    5;

SELECT
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs
UNION
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs
UNION
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    march_jobs;

SELECT
    quarter1_job_postings.job_title_short,
    quarter1_job_postings.job_location,
    quarter1_job_postings.job_via,
    quarter1_job_postings.job_posted_date::DATE,
    quarter1_job_postings.salary_year_avg,
    skills.skills,
    skills.type AS skill_type
FROM
    (
        SELECT
            *
        FROM
            january_jobs
        UNION ALL
        SELECT
            *
        FROM
            february_jobs
        UNION ALL
        SELECT
            *
        FROM
            march_jobs
    ) AS quarter1_job_postings
    LEFT JOIN skills_job_dim AS skills_to_job ON skills_to_job.job_id = quarter1_job_postings.job_id
    LEFT JOIN skills_dim AS skills ON skills.skill_id = skills_to_job.skill_id
WHERE
    quarter1_job_postings.salary_year_avg > 70000
    AND quarter1_job_postings.job_title_short = 'Data Analyst'
ORDER BY
    quarter1_job_postings.salary_year_avg DESC  cfvg