SELECT
  *
FROM ML.WEIGHTS(MODEL `taxi_model.fare_prediction_linear`)
ORDER BY ABS(weight) DESC