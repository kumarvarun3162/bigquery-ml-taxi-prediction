SELECT
  CASE EXTRACT(DAYOFWEEK FROM pickup_datetime)
    WHEN 1 THEN 'Sunday'
    WHEN 2 THEN 'Monday'
    WHEN 3 THEN 'Tuesday'
    WHEN 4 THEN 'Wednesday'
    WHEN 5 THEN 'Thursday'
    WHEN 6 THEN 'Friday'
    WHEN 7 THEN 'Saturday'
  END                                  AS day_of_week,
  ROUND(AVG(fare_amount), 2)           AS avg_fare,
  COUNT(*)                             AS total_trips
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2022`
WHERE
  fare_amount > 0
  AND fare_amount < 300
  AND trip_distance > 0
  AND trip_distance < 100
GROUP BY day_of_week
ORDER BY avg_fare DESC