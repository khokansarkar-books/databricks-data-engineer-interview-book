# Listings by chapter

Every code listing in the January 2027 edition of *Databricks Data Engineer Interview Guide*, one file each, named by question number. Files are as printed; corrections are in [`ERRATA.md`](../ERRATA.md).

Table and catalog names such as `prod.sales.orders` are examples. Replace them with your own before you run anything.

## Chapter 1. The Databricks Platform and the Lakehouse

| Question | File | Language | Notes |
|---|---|---|---|
| Q4 | [`q004-databricks-billed-dbus-drives-cost.sql`](ch01/q004-databricks-billed-dbus-drives-cost.sql) | SQL |  |
| Q5 | [`q005-unity-catalog-three-level-namespace.sql`](ch01/q005-unity-catalog-three-level-namespace.sql) | SQL |  |
| Q8 | [`q008-walk-me-through-medallion-architecture.sql`](ch01/q008-walk-me-through-medallion-architecture.sql) | SQL |  |

## Chapter 2. Apache Spark and PySpark Core

| Question | File | Language | Notes |
|---|---|---|---|
| Q9 | [`q009-explain-spark-execution-model-driver.py`](ch02/q009-explain-spark-execution-model-driver.py) | PySpark |  |
| Q10 | [`q010-transformations-actions-lazy-evaluation-matter-1.py`](ch02/q010-transformations-actions-lazy-evaluation-matter-1.py) | PySpark |  |
| Q10 | [`q010-transformations-actions-lazy-evaluation-matter-2.py`](ch02/q010-transformations-actions-lazy-evaluation-matter-2.py) | PySpark | Fragment: uses `expensive_transform`, `raw` from the surrounding text |
| Q12 | [`q012-catalyst-optimizer-read-explain-plan.sql`](ch02/q012-catalyst-optimizer-read-explain-plan.sql) | SQL |  |
| Q13 | [`q013-adaptive-query-execution-three-problems.py`](ch02/q013-adaptive-query-execution-three-problems.py) | PySpark |  |
| Q14 | [`q014-broadcast-sort-merge-shuffle-hash-1.py`](ch02/q014-broadcast-sort-merge-shuffle-hash-1.py) | PySpark |  |
| Q14 | [`q014-broadcast-sort-merge-shuffle-hash-2.sql`](ch02/q014-broadcast-sort-merge-shuffle-hash-2.sql) | SQL |  |
| Q16 | [`q016-cache-persist-caching-hurt-more.py`](ch02/q016-cache-persist-caching-hurt-more.py) | PySpark | Fragment: uses `build_features`, `evaluate`, `train` from the surrounding text |
| Q17 | [`q017-avoid-python-udfs-use-instead-1.py`](ch02/q017-avoid-python-udfs-use-instead-1.py) | PySpark | Fragment: uses `df` from the surrounding text |
| Q17 | [`q017-avoid-python-udfs-use-instead-2.sql`](ch02/q017-avoid-python-udfs-use-instead-2.sql) | SQL |  |
| Q18 | [`q018-handle-nulls-nested-json-structs-1.json`](ch02/q018-handle-nulls-nested-json-structs-1.json) | JSON |  |
| Q18 | [`q018-handle-nulls-nested-json-structs-2.py`](ch02/q018-handle-nulls-nested-json-structs-2.py) | PySpark |  |
| Q19 | [`q019-write-query-latest-record-per-1.sql`](ch02/q019-write-query-latest-record-per-1.sql) | SQL |  |
| Q19 | [`q019-write-query-latest-record-per-2.py`](ch02/q019-write-query-latest-record-per-2.py) | PySpark |  |
| Q19 | [`q019-write-query-latest-record-per-3.sql`](ch02/q019-write-query-latest-record-per-3.sql) | SQL |  |
| Q20 | [`q020-spark-connect-change-way-clients.py`](ch02/q020-spark-connect-change-way-clients.py) | PySpark |  |

## Chapter 3. Delta Lake Deep Dive

| Question | File | Language | Notes |
|---|---|---|---|
| Q21 | [`q021-delta-lake-transaction-log-contain.sql`](ch03/q021-delta-lake-transaction-log-contain.sql) | SQL |  |
| Q23 | [`q023-time-travel-work-limits-far.sql`](ch03/q023-time-travel-work-limits-far.sql) | SQL |  |
| Q24 | [`q024-write-merge-applies-cdc-upserts.sql`](ch03/q024-write-merge-applies-cdc-upserts.sql) | SQL |  |
| Q25 | [`q025-schema-enforcement-schema-evolution-add-1.py`](ch03/q025-schema-enforcement-schema-evolution-add-1.py) | PySpark | Fragment: uses `new_df` from the surrounding text |
| Q25 | [`q025-schema-enforcement-schema-evolution-add-2.sql`](ch03/q025-schema-enforcement-schema-evolution-add-2.sql) | SQL |  |
| Q26 | [`q026-partitioning-z-order-liquid-clustering.sql`](ch03/q026-partitioning-z-order-liquid-clustering.sql) | SQL | Fragment: `(...)` stands for the column list |
| Q27 | [`q027-deletion-vectors-they-change-reads.sql`](ch03/q027-deletion-vectors-they-change-reads.sql) | SQL |  |
| Q28 | [`q028-change-data-feed-use-downstream-1.sql`](ch03/q028-change-data-feed-use-downstream-1.sql) | SQL |  |
| Q28 | [`q028-change-data-feed-use-downstream-2.py`](ch03/q028-change-data-feed-use-downstream-2.py) | PySpark |  |
| Q29 | [`q029-managed-external-tables-unity-catalog.sql`](ch03/q029-managed-external-tables-unity-catalog.sql) | SQL |  |
| Q30 | [`q030-deep-clone-shallow-clone-each.sql`](ch03/q030-deep-clone-shallow-clone-each.sql) | SQL |  |
| Q31 | [`q031-uniform-iceberg-interoperability-would-team.sql`](ch03/q031-uniform-iceberg-interoperability-would-team.sql) | SQL |  |
| Q32 | [`q032-small-file-problem-causes-detection-1.sql`](ch03/q032-small-file-problem-causes-detection-1.sql) | SQL |  |
| Q32 | [`q032-small-file-problem-causes-detection-2.sql`](ch03/q032-small-file-problem-causes-detection-2.sql) | SQL |  |

## Chapter 4. Data Ingestion

| Question | File | Language | Notes |
|---|---|---|---|
| Q33 | [`q033-compare-copy-auto-loader-lakeflow.sql`](ch04/q033-compare-copy-auto-loader-lakeflow.sql) | SQL |  |
| Q34 | [`q034-auto-loader-track-files-directory.py`](ch04/q034-auto-loader-track-files-directory.py) | PySpark |  |
| Q35 | [`q035-auto-loader-handle-schema-inference-1.py`](ch04/q035-auto-loader-handle-schema-inference-1.py) | PySpark |  |
| Q35 | [`q035-auto-loader-handle-schema-inference-2.sql`](ch04/q035-auto-loader-handle-schema-inference-2.sql) | SQL |  |
| Q37 | [`q037-ingest-database-table-incrementally-there.py`](ch04/q037-ingest-database-table-incrementally-there.py) | PySpark |  |
| Q38 | [`q038-ingest-kafka-event-hubs-kinesis-1.sql`](ch04/q038-ingest-kafka-event-hubs-kinesis-1.sql) | SQL |  |
| Q38 | [`q038-ingest-kafka-event-hubs-kinesis-2.py`](ch04/q038-ingest-kafka-event-hubs-kinesis-2.py) | PySpark |  |
| Q39 | [`q039-ingest-semi-structured-json-use.sql`](ch04/q039-ingest-semi-structured-json-use.sql) | SQL |  |
| Q40 | [`q040-make-ingestion-idempotent-exactly-once-1.py`](ch04/q040-make-ingestion-idempotent-exactly-once-1.py) | PySpark |  |
| Q40 | [`q040-make-ingestion-idempotent-exactly-once-2.sql`](ch04/q040-make-ingestion-idempotent-exactly-once-2.sql) | SQL |  |
| Q41 | [`q041-handle-late-duplicate-malformed-files.sql`](ch04/q041-handle-late-duplicate-malformed-files.sql) | SQL |  |
| Q42 | [`q042-ingest-unstructured-files-pdfs-images.sql`](ch04/q042-ingest-unstructured-files-pdfs-images.sql) | SQL |  |

## Chapter 5. Transformation and Data Modelling

| Question | File | Language | Notes |
|---|---|---|---|
| Q44 | [`q044-deduplicate-streaming-table-batch-table-1.sql`](ch05/q044-deduplicate-streaming-table-batch-table-1.sql) | SQL |  |
| Q44 | [`q044-deduplicate-streaming-table-batch-table-2.py`](ch05/q044-deduplicate-streaming-table-batch-table-2.py) | PySpark |  |
| Q45 | [`q045-implement-scd-type-1-type-1.sql`](ch05/q045-implement-scd-type-1-type-1.sql) | SQL |  |
| Q45 | [`q045-implement-scd-type-1-type-2.sql`](ch05/q045-implement-scd-type-1-type-2.sql) | SQL |  |
| Q46 | [`q046-star-schema-wide-denormalised-tables.sql`](ch05/q046-star-schema-wide-denormalised-tables.sql) | SQL |  |
| Q47 | [`q047-views-materialized-views-streaming-tables.sql`](ch05/q047-views-materialized-views-streaming-tables.sql) | SQL |  |
| Q48 | [`q048-build-data-quality-checks-constraints.sql`](ch05/q048-build-data-quality-checks-constraints.sql) | SQL |  |
| Q49 | [`q049-explain-inner-left-semi-anti.sql`](ch05/q049-explain-inner-left-semi-anti.sql) | SQL |  |
| Q50 | [`q050-handle-skewed-join.py`](ch05/q050-handle-skewed-join.py) | PySpark | Fragment: uses `customers`, `orders` from the surrounding text |
| Q51 | [`q051-primary-foreign-keys-unity-catalog.sql`](ch05/q051-primary-foreign-keys-unity-catalog.sql) | SQL |  |
| Q52 | [`q052-design-gold-table-serves-bi.sql`](ch05/q052-design-gold-table-serves-bi.sql) | SQL |  |

## Chapter 6. Lakeflow Spark Declarative Pipelines

| Question | File | Language | Notes |
|---|---|---|---|
| Q53 | [`q053-lakeflow-spark-declarative-pipelines-formerly.py`](ch06/q053-lakeflow-spark-declarative-pipelines-formerly.py) | PySpark |  |
| Q54 | [`q054-streaming-table-materialized-view-pipeline.sql`](ch06/q054-streaming-table-materialized-view-pipeline.sql) | SQL |  |
| Q55 | [`q055-expectations-work-warn-drop-fail-1.py`](ch06/q055-expectations-work-warn-drop-fail-1.py) | PySpark |  |
| Q55 | [`q055-expectations-work-warn-drop-fail-2.sql`](ch06/q055-expectations-work-warn-drop-fail-2.sql) | SQL |  |
| Q56 | [`q056-auto-cdc-handle-out-order.sql`](ch06/q056-auto-cdc-handle-out-order.sql) | SQL |  |
| Q58 | [`q058-incremental-refresh-materialized-views-work.sql`](ch06/q058-incremental-refresh-materialized-views-work.sql) | SQL |  |
| Q59 | [`q059-monitor-pipeline-event-log-system.sql`](ch06/q059-monitor-pipeline-event-log-system.sql) | SQL |  |
| Q60 | [`q060-write-pipeline-output-kafka-external.py`](ch06/q060-write-pipeline-output-kafka-external.py) | PySpark |  |
| Q61 | [`q061-parameterise-pipeline-promote-across-environments-1.yml`](ch06/q061-parameterise-pipeline-promote-across-environments-1.yml) | YAML | Excerpt of a bundle or workflow file |
| Q61 | [`q061-parameterise-pipeline-promote-across-environments-2.py`](ch06/q061-parameterise-pipeline-promote-across-environments-2.py) | PySpark |  |

## Chapter 7. Structured Streaming and Real-Time Data

| Question | File | Language | Notes |
|---|---|---|---|
| Q63 | [`q063-explain-micro-batch-model-checkpoint.py`](ch07/q063-explain-micro-batch-model-checkpoint.py) | PySpark |  |
| Q64 | [`q064-output-modes-triggers-processingtime-availablenow.py`](ch07/q064-output-modes-triggers-processingtime-availablenow.py) | PySpark | Fragment: uses `df` from the surrounding text |
| Q65 | [`q065-watermarks-bound-state-handle-late.py`](ch07/q065-watermarks-bound-state-handle-late.py) | PySpark |  |
| Q66 | [`q066-stream-stream-stream-static-joins.py`](ch07/q066-stream-stream-stream-static-joins.py) | PySpark |  |
| Q67 | [`q067-use-foreachbatch-merge-delta-keep.py`](ch07/q067-use-foreachbatch-merge-delta-keep.py) | PySpark |  |
| Q68 | [`q068-state-store-rocksdb-state-growth-1.py`](ch07/q068-state-store-rocksdb-state-growth-1.py) | PySpark |  |
| Q68 | [`q068-state-store-rocksdb-state-growth-2.py`](ch07/q068-state-store-rocksdb-state-growth-2.py) | PySpark | Fragment: uses `events` from the surrounding text |
| Q71 | [`q071-monitor-streaming-lag-throughput.py`](ch07/q071-monitor-streaming-lag-throughput.py) | PySpark |  |

## Chapter 8. Orchestration with Lakeflow Jobs

| Question | File | Language | Notes |
|---|---|---|---|
| Q73 | [`q073-build-dependencies-if-else-conditions.yml`](ch08/q073-build-dependencies-if-else-conditions.yml) | YAML | Excerpt of a bundle file; see ERRATA.md |
| Q75 | [`q075-pass-parameters-task-values-between-1.py`](ch08/q075-pass-parameters-task-values-between-1.py) | PySpark |  |
| Q75 | [`q075-pass-parameters-task-values-between-2.sql`](ch08/q075-pass-parameters-task-values-between-2.sql) | SQL |  |
| Q76 | [`q076-retries-timeouts-notifications-design-job.yml`](ch08/q076-retries-timeouts-notifications-design-job.yml) | YAML | Excerpt of a bundle file; see ERRATA.md |
| Q78 | [`q078-should-production-job-run-service-1.sql`](ch08/q078-should-production-job-run-service-1.sql) | SQL |  |
| Q78 | [`q078-should-production-job-run-service-2.yml`](ch08/q078-should-production-job-run-service-2.yml) | YAML | Excerpt of a bundle or workflow file |
| Q79 | [`q079-backfill-two-years-history-job-1.sql`](ch08/q079-backfill-two-years-history-job-1.sql) | SQL |  |
| Q79 | [`q079-backfill-two-years-history-job-2.yml`](ch08/q079-backfill-two-years-history-job-2.yml) | YAML | Excerpt of a bundle or workflow file |

## Chapter 9. Governance and Security with Unity Catalog

| Question | File | Language | Notes |
|---|---|---|---|
| Q81 | [`q081-privileges-inherit-grant-revoke-deny.sql`](ch09/q081-privileges-inherit-grant-revoke-deny.sql) | SQL |  |
| Q82 | [`q082-write-row-filter-column-mask-1.sql`](ch09/q082-write-row-filter-column-mask-1.sql) | SQL |  |
| Q82 | [`q082-write-row-filter-column-mask-2.sql`](ch09/q082-write-row-filter-column-mask-2.sql) | SQL |  |
| Q83 | [`q083-abac-policies-governed-tags-scale.sql`](ch09/q083-abac-policies-governed-tags-scale.sql) | SQL |  |
| Q84 | [`q084-storage-credentials-external-locations-volumes.sql`](ch09/q084-storage-credentials-external-locations-volumes.sql) | SQL |  |
| Q85 | [`q085-lineage-work-use-impact-analysis.sql`](ch09/q085-lineage-work-use-impact-analysis.sql) | SQL |  |
| Q86 | [`q086-system-tables-give-three-queries-1.sql`](ch09/q086-system-tables-give-three-queries-1.sql) | SQL |  |
| Q86 | [`q086-system-tables-give-three-queries-2.sql`](ch09/q086-system-tables-give-three-queries-2.sql) | SQL |  |
| Q86 | [`q086-system-tables-give-three-queries-3.sql`](ch09/q086-system-tables-give-three-queries-3.sql) | SQL |  |
| Q87 | [`q087-delta-sharing-open-sharing-databricks.sql`](ch09/q087-delta-sharing-open-sharing-databricks.sql) | SQL |  |
| Q88 | [`q088-isolate-dev-test-prod-catalogs.sql`](ch09/q088-isolate-dev-test-prod-catalogs.sql) | SQL |  |
| Q89 | [`q089-handle-pii-tagging-masking-right.sql`](ch09/q089-handle-pii-tagging-masking-right.sql) | SQL |  |

## Chapter 10. Performance Tuning and Cost Optimisation

| Question | File | Language | Notes |
|---|---|---|---|
| Q91 | [`q091-spot-skew-spill-heavy-shuffle.sql`](ch10/q091-spot-skew-spill-heavy-shuffle.sql) | SQL |  |
| Q92 | [`q092-file-pruning-data-skipping-make.sql`](ch10/q092-file-pruning-data-skipping-make.sql) | SQL |  |
| Q93 | [`q093-choose-liquid-clustering-keys-use.sql`](ch10/q093-choose-liquid-clustering-keys-use.sql) | SQL |  |
| Q94 | [`q094-predictive-optimization-still-job.sql`](ch10/q094-predictive-optimization-still-job.sql) | SQL |  |
| Q95 | [`q095-fix-out-memory-errors-driver.py`](ch10/q095-fix-out-memory-errors-driver.py) | PySpark |  |
| Q96 | [`q096-autoscaling-spot-instances-compute-policies.json`](ch10/q096-autoscaling-spot-instances-compute-policies.json) | JSON |  |
| Q97 | [`q097-track-attribute-cost-billing-system.sql`](ch10/q097-track-attribute-cost-billing-system.sql) | SQL |  |
| Q99 | [`q099-five-tuning-settings-check-first.py`](ch10/q099-five-tuning-settings-check-first.py) | PySpark |  |

## Chapter 11. CI/CD and Engineering Practices

| Question | File | Language | Notes |
|---|---|---|---|
| Q101 | [`q101-declarative-automation-bundles-formerly-asset.yml`](ch11/q101-declarative-automation-bundles-formerly-asset.yml) | YAML |  |
| Q102 | [`q102-use-bundle-variables-targets-dev.yml`](ch11/q102-use-bundle-variables-targets-dev.yml) | YAML | Excerpt of a bundle or workflow file |
| Q103 | [`q103-walk-through-ci-cd-pipeline.yml`](ch11/q103-walk-through-ci-cd-pipeline.yml) | YAML | Excerpt of a bundle or workflow file |
| Q104 | [`q104-unit-test-pyspark-code-integration-1.py`](ch11/q104-unit-test-pyspark-code-integration-1.py) | PySpark |  |
| Q104 | [`q104-unit-test-pyspark-code-integration-2.py`](ch11/q104-unit-test-pyspark-code-integration-2.py) | PySpark |  |
| Q105 | [`q105-manage-secrets-avoid-hard-coded-1.py`](ch11/q105-manage-secrets-avoid-hard-coded-1.py) | PySpark |  |
| Q105 | [`q105-manage-secrets-avoid-hard-coded-2.sh`](ch11/q105-manage-secrets-avoid-hard-coded-2.sh) | Shell |  |

Chapter 12 (design scenarios) has no code listings.
