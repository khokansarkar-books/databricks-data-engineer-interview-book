# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q68. The state store: RocksDB, state growth and transformWithState.
# Listing 2 of 2 for this question, as printed in the book.
# Fragment: uses events from the surrounding text.

from pyspark.sql.streaming import StatefulProcessor

class DeviceAlert(StatefulProcessor):
    def init(self, handle):
        self.last = handle.getValueState("last_reading", "temp DOUBLE")
        self.handle = handle
    def handleInputRows(self, key, rows, timerValues):
        for pdf in rows:                        # batches of rows for this key
            ...                                 # compare with self.last, emit alerts,
                                                # register a timer to expire idle devices

alerts = (events.groupBy("device_id")
            .transformWithStateInPandas(DeviceAlert(), outputStructType="device_id STRING, alert STRING",
                                        outputMode="Append", timeMode="ProcessingTime"))
