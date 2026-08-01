SELECT
  feature,
  attribution
FROM ML.GLOBAL_EXPLAIN(
  MODEL taxi_model.fare_prediction_linear
)
ORDER BY attribution DESC;