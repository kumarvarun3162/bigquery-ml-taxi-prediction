SELECT
  COUNT(*)                   AS total_rows,
  ROUND(AVG(fare_amount), 2) AS avg_fare,
  ROUND(MIN(fare_amount), 2) AS min_fare,
  ROUND(MAX(fare_amount), 2) AS max_fare,
  ROUND(AVG(trip_distance), 2) AS avg_distance
FROM `taxi_model.clean_taxi_data`