SELECT
  COUNTIF(fare_amount IS NULL)      AS null_fares,
  COUNTIF(trip_distance IS NULL)    AS null_distance,
  COUNTIF(passenger_count IS NULL)  AS null_passengers,
  COUNTIF(fare_amount <= 0)         AS zero_or_negative_fare,
  COUNTIF(trip_distance <= 0)       AS zero_or_negative_distance
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2022`