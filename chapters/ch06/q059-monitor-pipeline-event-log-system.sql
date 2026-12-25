-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q59. How do you monitor a pipeline with its event log system table?
-- Listing 1 of 1 for this question, as printed in the book.

-- Failed updates in the last 7 days
SELECT origin.update_id, timestamp, message
FROM event_log('<pipeline-id>')
WHERE event_type = 'update_progress'
  AND details:update_progress.state = 'FAILED'
  AND timestamp >= current_timestamp() - INTERVAL 7 DAYS;

-- Rows written per table per update
SELECT origin.flow_name, origin.update_id,
       SUM(details:flow_progress.metrics.num_output_rows::bigint) AS rows_written
FROM event_log('<pipeline-id>')
WHERE event_type = 'flow_progress'
GROUP BY ALL ORDER BY origin.update_id DESC;
