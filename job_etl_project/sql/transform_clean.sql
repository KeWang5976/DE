INSERT INTO clean_data (
    job_id,
    title,
    company,
    location,
    salary,
    posted_date,
    job_type,
    source,
    ingestion_time
)
SELECT
    job_id,
    TRIM(title) AS title,
    TRIM(company) AS company,
    TRIM(location) AS location,
    TRIM(salary) AS salary,
    posted_date,
    TRIM(job_type) AS job_type,
    TRIM(source) AS source,
    ingestion_time
FROM raw_jobs;