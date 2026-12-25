-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q86. What are system tables? Give three queries a data engineer runs on them.
-- Listing 3 of 3 for this question, as printed in the book.

SELECT event_time, user_identity.email, action_name
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND request_params.full_name_arg = 'prod.hr.salaries'
  AND event_date >= current_date() - INTERVAL 7 DAYS
ORDER BY event_time DESC;
