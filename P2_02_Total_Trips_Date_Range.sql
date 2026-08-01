SELECT
  COUNT(*)           AS total_trips,
  MIN(pickup_datetime) AS earliest_trip,
  MAX(pickup_datetime) AS latest_trip
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2022`