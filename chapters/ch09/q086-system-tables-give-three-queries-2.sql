-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q86. What are system tables? Give three queries a data engineer runs on them.
-- Listing 2 of 3 for this question, as printed in the book.

SELECT job_id,
       count(*) AS runs,
       count_if(result_state = 'FAILED') AS failed,
       round(100 * count_if(result_state = 'FAILED') / count(*), 1) AS failure_pct
FROM system.lakeflow.job_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 30 DAYS
  AND result_state IS NOT NULL
GROUP BY job_id ORDER BY failure_pct DESC;
