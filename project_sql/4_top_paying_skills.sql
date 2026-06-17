/*-- What are the top-paying skills for data analysts?
Find top 5 skills with the highest average*/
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
    25;

/*Key Insights & Trends
 **Specialized technical skills command the highest salaries. 
Skills such as SVN ($400K),Solidity ($179K), and Couchbase ($160K) are
associated with premium salaries, suggesting that
niche expertise is highly valued and often harder to find in the market.

 **AI, Machine Learning, and Data Engineering skills are strongly represented.
Tools and frameworks like DataRobot, MXNet, Keras, PyTorch,
TensorFlow, Hugging Face, Kafka, and Airflow appear throughout the list,
indicating that higher-paying Data Analyst roles increasingly overlap with
machine learning and data engineering responsibilities.

 **Modern cloud and DevOps technologies are becoming valuable for analysts.
Skills such as Terraform, Ansible, Puppet, GitLab, Bitbucket, and
VMware show that organizations are rewarding analysts who can work beyond
traditional reporting and understand data infrastructure, automation, and
deployment workflows.

[
{
"skills": "svn",
"avg_salary": "400000"
},
{
"skills": "solidity",
"avg_salary": "179000"
},
{
"skills": "couchbase",
"avg_salary": "160515"
},
{
"skills": "datarobot",
"avg_salary": "155486"
},
{
"skills": "golang",
"avg_salary": "155000"
},
{
"skills": "mxnet",
"avg_salary": "149000"
},
{
"skills": "dplyr",
"avg_salary": "147633"
},
{
"skills": "vmware",
"avg_salary": "147500"
},
{
"skills": "terraform",
"avg_salary": "146734"
},
{
"skills": "twilio",
"avg_salary": "138500"
},
{
"skills": "gitlab",
"avg_salary": "134126"
},
{
"skills": "kafka",
"avg_salary": "129999"
},
{
"skills": "puppet",
"avg_salary": "129820"
},
{
"skills": "keras",
"avg_salary": "127013"
},
{
"skills": "pytorch",
"avg_salary": "125226"
},
{
"skills": "perl",
"avg_salary": "124686"
},
{
"skills": "ansible",
"avg_salary": "124370"
},
{
"skills": "hugging face",
"avg_salary": "123950"
},
{
"skills": "tensorflow",
"avg_salary": "120647"
},
{
"skills": "cassandra",
"avg_salary": "118407"
},
{
"skills": "notion",
"avg_salary": "118092"
},
{
"skills": "atlassian",
"avg_salary": "117966"
},
{
"skills": "bitbucket",
"avg_salary": "116712"
},
{
"skills": "airflow",
"avg_salary": "116387"
},
{
"skills": "scala",
"avg_salary": "115480"
}
] */