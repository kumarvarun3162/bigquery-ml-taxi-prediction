SELECT
  mean_absolute_error,
  mean_squared_error,
  mean_squared_log_error,
  median_absolute_error,
  r2_score,
  explained_variance
FROM ML.EVALUATE(
  MODEL `taxi_model.fare_prediction_boosted`,
  (
    SELECT
      trip_distance,
      passenger_count,
      pickup_hour,
      pickup_dayofweek,
      pickup_month,
      fare_amount
    FROM `taxi_model.clean_taxi_data`
  )
)