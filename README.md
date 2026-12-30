<p align="center">
  <a href="https://www.amazon.com/dp/B0HV2236TZ"><img src="docs/images/cover.jpg" width="240" alt="Databricks Data Engineer Interview Guide cover"></a>
</p>

<h1 align="center">Databricks Data Engineer Interview Guide</h1>

<p align="center"><b>111 Questions and Answers, from Spark Fundamentals to Production Lakehouse Design</b></p>

<p align="center">Companion code for the book by <b>Khokan Sarkar</b><br>
January 2027 edition · The Databricks Interview Guide Series</p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HV2236TZ"><b>Kindle eBook</b></a> ·
  <a href="https://www.amazon.com/dp/B0HTC71C9L"><b>Paperback</b></a>
</p>

---

## About the book

Databricks interviews rarely test definitions. They test whether you can explain a design choice, debug a slow job and defend a trade-off under follow-up questions. This book covers 111 questions across 12 chapters, from Apache Spark fundamentals to production lakehouse design. Every answer gives what the interviewer is checking, a 30-second answer to say first, a deep dive with working SQL and PySpark, the likely follow-ups and the red flags to avoid.

## What is in this repository

- **All 109 code listings from the book**, one file each, in [`chapters/`](chapters/README.md), named by question number: for example `chapters/ch03/q024-write-merge-applies-cdc-upserts.sql` holds the MERGE from Q24.
- **61 SQL, 37 PySpark, 8 YAML (bundles and workflows), 2 JSON and 1 shell listing**, covering Spark, Delta Lake, Auto Loader, Lakeflow Spark Declarative Pipelines, Structured Streaming, Lakeflow Jobs, Unity Catalog, performance, cost and CI/CD.
- **[`ERRATA.md`](ERRATA.md)**: corrections to printed listings, and what has and has not been tested.

## Figures from the book

<p align="center"><img src="docs/images/book-map.png" width="720" alt="Book map: 12 chapters, 111 questions"><br>
<i>Book map: twelve chapters from platform basics to system design.</i></p>

<p align="center"><img src="docs/images/spark-execution-model.png" width="720" alt="Spark execution model"><br>
<i>Figure 2.2: the Spark execution model, from driver to tasks on executors.</i></p>

<p align="center"><img src="docs/images/clickstream-architecture.png" width="720" alt="Clickstream architecture"><br>
<i>Figure 12.2: a clickstream design scenario, Kafka to dashboard with an optional real-time path.</i></p>

<p align="center">
  Get the book: <a href="https://www.amazon.com/dp/B0HV2236TZ"><b>Kindle eBook</b></a> ·
  <a href="https://www.amazon.com/dp/B0HTC71C9L"><b>Paperback</b></a>
</p>

## Requirements

- A Databricks workspace with Unity Catalog. Most listings use Databricks-only features: Unity Catalog, Lakeflow pipelines and jobs, system tables, Delta Lake commands and Declarative Automation Bundles.
- Databricks Runtime 17.3 LTS or later, or serverless compute. A few listings name a newer runtime in their comments; the book says which.
- For the bundle and CI/CD listings (chapter 11): the Databricks CLI.
- Some PySpark listings also run on open-source Apache Spark 4 (see [`ERRATA.md`](ERRATA.md)).

## How to use the code

1. Clone the repository, or add it to your workspace as a Git folder.
2. Find the question you are studying in [`chapters/README.md`](chapters/README.md) and open its file.
3. Replace the example catalog, schema and table names (such as `prod.sales.orders`) with your own, and run the listing in a notebook or the SQL editor.

Some listings are fragments that continue an earlier example. Their first lines say so, and the index lists them.

**Expected results:** the book explains what each listing returns. No listing needs sample data from this repository.

**Clean-up:** listings that create objects use example names. Drop any catalogs, schemas, tables, volumes, shares or jobs you create when you finish, and remove any grants you added.

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-data-engineer-interview/#posts): short, practical fixes for real problems

## Also in The Databricks Interview Guide Series

- **Databricks Data Architect Interview Guide**: [Paperback](https://www.amazon.com/dp/B0HTC3R7JG)

More books by Khokan Sarkar: [search on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks).

## Licence

The code in this repository is under the [MIT licence](LICENSE). The book's text, diagrams, cover and the images in `docs/images` are © 2026, 2027 Khokan Sarkar, all rights reserved.

Databricks is a trademark of its owner. This is an independent project, not affiliated with or endorsed by Databricks.
