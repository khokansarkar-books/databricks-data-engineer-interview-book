# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q55. How do expectations work (warn, drop, fail), and where do you see the results?
# Listing 1 of 2 for this question, as printed in the book.

from pyspark import pipelines as dp

rules = {
  "valid_id":       "order_id IS NOT NULL",
  "positive_total": "amount > 0",
  "known_currency": "currency IN ('INR','USD','EUR')",
}

@dp.table
@dp.expect_all_or_drop(rules)                     # drop rows that break any rule
@dp.expect("has_email", "email IS NOT NULL")     # warn only
def silver_orders():
    return spark.readStream.table("bronze_orders")

@dp.table
def quarantine_orders():
    bad = " OR ".join(f"NOT ({r})" for r in rules.values())
    return spark.readStream.table("bronze_orders").where(bad)
