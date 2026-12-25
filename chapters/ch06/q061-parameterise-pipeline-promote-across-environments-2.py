# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q61. How do you parameterise a pipeline and promote it across environments?
# Listing 2 of 2 for this question, as printed in the book.

from pyspark import pipelines as dp

landing = spark.conf.get("landing_path")

@dp.table
def bronze_orders():
    return (spark.readStream.format("cloudFiles")
              .option("cloudFiles.format", "json").load(landing))
