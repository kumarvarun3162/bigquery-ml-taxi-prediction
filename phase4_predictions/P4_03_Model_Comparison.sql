SELECT 'Linear Regression' AS model_name,
  mean_absolute_error,
  r2_score
FROM ML.EVALUATE(MODEL `taxi_model.fare_prediction_linear`,
  (SELECT trip_distance, passenger_count, pickup_hour,
    pickup_dayofweek, pickup_month, fare_amount
   FROM `taxi_model.clean_taxi_data`))

UNION ALL

SELECT 'Boosted Trees' AS model_name,
  mean_absolute_error,
  r2_score
FROM ML.EVALUATE(MODEL `taxi_model.fare_prediction_boosted`,
  (SELECT trip_distance, passenger_count, pickup_hour,
    pickup_dayofweek, pickup_month, fare_amount
   FROM `taxi_model.clean_taxi_data`))