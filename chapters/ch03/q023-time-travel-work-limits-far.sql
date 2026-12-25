-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q23. How does time travel work, and what limits how far back you can go?
-- Listing 1 of 1 for this question, as printed in the book.

-- Read an old version
SELECT * FROM prod.sales.orders VERSION AS OF 118;
SELECT * FROM prod.sales.orders TIMESTAMP AS OF '2026-11-20 06:00:00';

-- What changed between two versions?
SELECT * FROM prod.sales.orders VERSION AS OF 120
EXCEPT ALL
SELECT * FROM prod.sales.orders VERSION AS OF 118;

-- Undo a bad load
RESTORE TABLE prod.sales.orders TO VERSION AS OF 118;
