# Errata and test notes

For *Databricks Data Engineer Interview Guide*, January 2027 edition.

The files in [`chapters/`](chapters/README.md) are kept exactly as printed, so they match your copy of the book. Corrections are listed here. If you find a problem, open an issue with the question number and the error message.

## Corrections to printed listings

### Q73 and Q76: quote `${...}` references inside `{ }` in bundle YAML

In YAML, a value inside an inline `{ ... }` mapping cannot contain unquoted braces, so `${resources...}` and `${var...}` references there must be in quotes. As printed, these two excerpts fail to parse.

**Q73** (`chapters/ch08/q073-build-dependencies-if-else-conditions.yml`), lines with `pipeline_task` and `sql_task`:

```yaml
    pipeline_task: { pipeline_id: "${resources.pipelines.orders.id}" }
```

```yaml
    sql_task: { alert: { alert_id: "${var.no_data_alert_id}" }, warehouse_id: "${var.warehouse_id}" }
```

**Q76** (`chapters/ch08/q076-retries-timeouts-notifications-design-job.yml`), the `webhook_notifications` line:

```yaml
  on_failure: [{ id: "${var.slack_destination_id}" }]
```

Alternatively, write these as block mappings (one key per line), where no quotes are needed.

## Notes on printed listings

- **Q18:** the sample JSON record is wrapped over two lines to fit the page. Spark reads JSON as one record per line by default, so keep each record on one line in your files, or read with `.option("multiLine", "true")`.
- **Q19:** `QUALIFY` is Databricks SQL. Open-source Spark does not support it; use the PySpark version in the same question there.
- **Fragments:** 15 listings continue an earlier example or show part of a bundle file. Their header comments say so, and [`chapters/README.md`](chapters/README.md) lists them.
- **Example names:** catalogs, tables, buckets, email addresses and IDs such as `prod.sales.orders`, `s3://acme-landing/` and `data-oncall@company.com` are fictional. Replace them with your own.

## What has been tested

Tested on 26 December 2026.

**Every file was parse-checked:**

| Language | Files | Result |
|---|---|---|
| PySpark | 37 | All parse (Python `ast`). Undefined names checked with pyflakes: only the fragments listed above use names from earlier examples. |
| SQL | 61 | 52 parse with the sqlglot Databricks dialect. The other 9 use Delta Lake or Lakeflow syntax that sqlglot does not support (`EXPECT ... ON VIOLATION`, `RESTORE`, `REORG`, `DESCRIBE DETAIL`, `CLUSTER BY AUTO`); these were checked by hand against the Databricks SQL reference. |
| YAML | 8 | 6 parse. Q73 and Q76 need the corrections above. |
| JSON | 2 | Both parse (Q18 is one wrapped record). |
| Shell | 1 | Parses (`bash -n`). |

**These listings were run on open-source Apache Spark 4.0.1 (local mode), with small test data:**

| Question | What was checked | Result |
|---|---|---|
| Q17 | The Python UDF, pandas UDF and built-in expression give the same tier for every row, including nulls | Pass |
| Q18 | Nested JSON is flattened; `explode_outer` keeps both items and `coalesce` turns a null quantity into 0 | Pass |
| Q19 | Latest record per customer, with the tie-breaker (PySpark); running total and 7-day average (SQL) | Pass |
| Q50 | The salted join returns the same rows as a plain join on skewed data | Pass |
| Q104 | The unit test from the book passes with pytest and a local `spark` fixture | Pass |

**Not tested on a Databricks workspace yet.** Listings that use Unity Catalog, Lakeflow pipelines and jobs, Auto Loader, system tables, OpenSharing (formerly Delta Sharing), bundles or the Databricks CLI need a real workspace and were checked by reading only. Delta Lake commands were not run locally, because the Delta Lake libraries could not be downloaded in the test environment.
