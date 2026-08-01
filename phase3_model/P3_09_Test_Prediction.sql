SELECT *
FROM ML.PREDICT(
  MODEL taxi_model.fare_prediction_linear,
  (
    SELECT
      CAST(5.0 AS NUMERIC) AS trip_distance,
      2 AS passenger_count,
      14 AS pickup_hour,
      3 AS pickup_dayofweek,
      6 AS pickup_month
  )
);