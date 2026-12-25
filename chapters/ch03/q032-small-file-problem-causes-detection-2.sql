-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q32. The small-file problem: causes, detection and fixes.
-- Listing 2 of 2 for this question, as printed in the book.

ALTER TABLE prod.bronze.events SET TBLPROPERTIES (
  'delta.autoOptimize.optimizeWrite' = 'true',   -- fewer, larger files per write
  'delta.autoOptimize.autoCompact'   = 'true');  -- small compaction after writes

OPTIMIZE prod.bronze.events;   -- compact now
