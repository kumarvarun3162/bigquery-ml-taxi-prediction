SELECT
  EXTRACT(MONTH FROM pickup_datetime) AS month,
  COUNT(*)                            AS total_trips,
  ROUND(AVG(fare_amount), 2)          AS avg_fare
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2022`
WHERE
  fare_amount > 0
  AND fare_amount < 300
  AND trip_distance > 0
  AND trip_distance < 100
GROUP BY month
ORDER BY month