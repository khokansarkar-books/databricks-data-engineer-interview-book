# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q16. cache vs persist: when does caching hurt more than it helps?
# Listing 1 of 1 for this question, as printed in the book.
# Fragment: uses build_features, evaluate, train from the surrounding text.

features = build_features(spark.table("prod.ml.events"))   # expensive
features.persist()             # lazy
features.count()               # materialises the cache
train(features.filter("split = 'train'"))
evaluate(features.filter("split = 'test'"))
features.unpersist()           # free memory when done
