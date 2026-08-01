CREATE OR REPLACE TABLE `taxi_model.batch_predictions` AS
SELECT
  trip_distance,
  passenger_count,
  pickup_hour,
  pickup_dayofweek,
  pickup_month,
  fare_amount                    AS actual_fare,
  predicted_fare_amount          AS predicted_fare,
  ROUND(ABS(fare_amount - predicted_fare_amount), 2) AS error_amount
FROM ML.PREDICT(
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
    LIMIT 10000
  )
)