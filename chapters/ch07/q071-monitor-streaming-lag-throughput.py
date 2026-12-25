# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q71. How do you monitor streaming lag and throughput?
# Listing 1 of 1 for this question, as printed in the book.

from pyspark.sql.streaming import StreamingQueryListener

class LagListener(StreamingQueryListener):
    def onQueryStarted(self, event): pass
    def onQueryIdle(self, event): pass
    def onQueryTerminated(self, event): pass
    def onQueryProgress(self, event):
        p = event.progress
        for s in p.sources:
            print(p.name, p.batchId, p.inputRowsPerSecond,
                  p.processedRowsPerSecond, s.metrics)   # send to a table or tool

spark.streams.addListener(LagListener())
