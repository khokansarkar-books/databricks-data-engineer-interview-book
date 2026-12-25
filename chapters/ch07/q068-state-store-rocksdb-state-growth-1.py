# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q68. The state store: RocksDB, state growth and transformWithState.
# Listing 1 of 2 for this question, as printed in the book.

spark.conf.set("spark.sql.streaming.stateStore.providerClass",
               "com.databricks.sql.streaming.state.RocksDBStateStoreProvider")
spark.conf.set("spark.sql.streaming.stateStore.rocksdb.changelogCheckpointing.enabled", "true")
