-- Replace the project ID and the TODO column.
CREATE OR REPLACE TABLE `taxi_analytics.w12_fact_trips_partitioned`
PARTITION BY pickup_date
AS SELECT * FROM `taxi_analytics.w12_fact_trips`;
