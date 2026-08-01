CREATE OR REPLACE MODEL `taxi_model.fare_prediction_linear`
OPTIONS(
  model_type         = 'linear_reg',
  input_label_cols   = ['fare_amount'],
  data_split_method  = 'AUTO_SPLIT',
  enable_global_explain = TRUE
) AS
SELECT
  trip_distance,
  passenger_count,
  pickup_hour,
  pickup_dayofweek,
  pickup_month,
  fare_amount
FROM `taxi_model.clean_taxi_data`