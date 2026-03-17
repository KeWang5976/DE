CREATE TABLE raw_jobs (
    job_id INTEGER PRIMARY KEY,
    title TEXT,
    company TEXT,
    location TEXT,
    salary TEXT,
    posted_date DATE,
    job_type TEXT,
    source TEXT,
    ingestion_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);