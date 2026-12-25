-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q55. How do expectations work (warn, drop, fail), and where do you see the results?
-- Listing 2 of 2 for this question, as printed in the book.

SELECT timestamp, details:flow_progress.data_quality.expectations AS expectations
FROM event_log('<pipeline-id>')
WHERE event_type = 'flow_progress'
  AND details:flow_progress.data_quality IS NOT NULL
ORDER BY timestamp DESC;
