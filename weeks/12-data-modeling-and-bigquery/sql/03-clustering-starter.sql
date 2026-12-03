-- Complete both TODO columns and replace YOUR_PROJECT_ID.
CREATE OR REPLACE TABLE `taxi_analytics.w12_fact_trips_clustered`
PARTITION BY pickup_date
CLUSTER BY pickup_zone_id
AS SELECT * FROM `taxi_analytics.w12_fact_trips`;
