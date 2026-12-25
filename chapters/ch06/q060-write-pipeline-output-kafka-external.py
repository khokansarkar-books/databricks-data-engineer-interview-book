# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q60. How do you write pipeline output to Kafka or an external Delta table with sinks?
# Listing 1 of 1 for this question, as printed in the book.

from pyspark import pipelines as dp
from pyspark.sql import functions as F

dp.create_sink(
    name="orders_topic",
    format="kafka",
    options={
        "kafka.bootstrap.servers": "broker1:9093",
        "topic": "orders.cleaned",
    })

@dp.append_flow(target="orders_topic")
def publish_orders():
    return (spark.readStream.table("silver_orders")
              .select(F.col("order_id").cast("string").alias("key"),
                      F.to_json(F.struct("*")).alias("value")))
