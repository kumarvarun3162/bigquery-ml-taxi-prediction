CREATE OR REPLACE TABLE `taxi_model.clean_taxi_data` AS
SELECT
  trip_distance,
  fare_amount,
  passenger_count,
  EXTRACT(HOUR FROM pickup_datetime)        AS pickup_hour,
  EXTRACT(DAYOFWEEK FROM pickup_datetime)   AS pickup_dayofweek,
  EXTRACT(MONTH FROM pickup_datetime)       AS pickup_month
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2022`
WHERE
  fare_amount > 0
  AND fare_amount < 300
  AND trip_distance > 0
  AND trip_distance < 100
  AND passenger_count > 0
  AND passenger_count <= 6
  AND pickup_datetime IS NOT NULL
LIMIT 500000