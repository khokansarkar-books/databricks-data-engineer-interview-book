-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q42. How do you ingest unstructured files (PDFs, images) for downstream AI use?
-- Listing 1 of 1 for this question, as printed in the book.

-- 1. Raw documents, incremental
CREATE OR REFRESH STREAMING TABLE prod.docs.raw_files
AS SELECT path, modificationTime, length, content
FROM STREAM read_files('/Volumes/prod/docs/contracts/', format => 'binaryFile');

-- 2. Parse to structured text and layout
CREATE OR REFRESH STREAMING TABLE prod.docs.parsed
AS SELECT path, ai_parse_document(content) AS parsed
FROM STREAM prod.docs.raw_files;

-- 3. Chunks (from a Python step or SQL functions), then a vector index
--    syncing from prod.docs.chunks with columns: chunk_id, path, page, text
