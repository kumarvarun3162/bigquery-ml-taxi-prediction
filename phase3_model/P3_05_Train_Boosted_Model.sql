CREATE OR REPLACE MODEL `taxi_model.fare_prediction_boosted`
OPTIONS(
  model_type       = 'boosted_tree_regressor',
  input_label_cols = ['fare_amount'],
  num_parallel_tree = 1,
  max_iterations   = 50,
  data_split_method = 'AUTO_SPLIT'
) AS
SELECT
  trip_distance,
  passenger_count,
  pickup_hour,
  pickup_dayofweek,
  pickup_month,
  fare_amount
FROM `taxi_model.clean_taxi_data`