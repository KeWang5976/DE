import pandas as pd
import psycopg2
from dotenv import load_dotenv # type: ignore
import os
load_dotenv()
df = pd.read_csv("data/jobs_raws.csv")
print(df.head())#确定数据读入

connection = psycopg2.connect(
    host=os.getenv("DB_HOST"),
    port=os.getenv("DB_PORT"),
    database=os.getenv("DB_NAME"),
    user=os.getenv("DB_USER"),
    password=os.getenv("DB_PASS")
)

cur = connection.cursor()
for _, row in df.iterrows():
    cur.execute("""
        INSERT INTO raw_jobs (job_id, title, company, location, salary, posted_date, job_type, source)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        row["job_id"],
        row["title"],
        row["company"],
        row["location"],
        row["salary"],
        row["posted_date"],
        row["job_type"],
        row["source"]
    ))

connection.commit()
cur.close()
connection.close()
print("all data insert")
