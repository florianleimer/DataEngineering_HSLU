-- Complete every TODO and replace YOUR_PROJECT_ID before running.
-- Only the derived w12_fact_trips table is replaced.
CREATE OR REPLACE TABLE `taxi_analytics.w12_fact_trips` AS
SELECT
  row_hash,
  source_month,
  tpep_pickup_datetime AS pickup_time,
  tpep_dropoff_datetime AS dropoff_time,
  DATE(tpep_pickup_datetime) AS pickup_date,
  PULocationID AS pickup_zone_id,
  DOLocationID AS dropoff_zone_id,
  trip_distance AS trip_distance_miles,
  fare_amount AS fare_amount_usd
FROM `taxi_analytics.yellow_trips`
WHERE source_month IN (DATE '2024-01-01', DATE '2024-02-01');
