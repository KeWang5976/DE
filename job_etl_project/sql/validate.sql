SELECT COUNT(*) AS raw_count
FROM raw_jobs;

SELECT COUNT(*) AS clean_count
FROM clean_data;

SELECT *
FROM clean_data
ORDER BY job_id
LIMIT 10;