# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q37. How do you ingest a database table incrementally when there is no CDC?
# Listing 1 of 1 for this question, as printed in the book.

from pyspark.sql import functions as F

last_ts = (spark.table("prod.ops.watermarks")
             .filter("source = 'erp.orders'").first()["last_ts"])

query = f"""SELECT * FROM dbo.orders
            WHERE updated_at > DATEADD(minute, -10, '{last_ts}')"""   # 10-min overlap

changes = (spark.read.format("sqlserver")
             .option("host", "erp-db.internal")
             .option("database", "erp")
             .option("query", query)
             .option("user", dbutils.secrets.get("erp", "user"))
             .option("password", dbutils.secrets.get("erp", "password"))
             .load())

# MERGE into silver (dedupe on order_id, latest updated_at wins) - see Q24
# then, only if the MERGE succeeded:
new_ts = changes.agg(F.max("updated_at")).first()[0]
