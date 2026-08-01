SELECT
  iteration,
  training_run,
  eval_loss
FROM ML.TRAINING_INFO(
MODEL taxi_model.fare_prediction_boosted)
ORDER BY iteration;