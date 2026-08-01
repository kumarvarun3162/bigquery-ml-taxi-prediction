SELECT
  ROUND(AVG(error_amount), 2)    AS avg_error_dollars,
  ROUND(MIN(error_amount), 2)    AS best_prediction,
  ROUND(MAX(error_amount), 2)    AS worst_prediction,
  ROUND(AVG(actual_fare), 2)     AS avg_actual_fare,
  ROUND(AVG(predicted_fare), 2)  AS avg_predicted_fare,
  COUNTIF(error_amount < 2)      AS predictions_within_2_dollars,
  COUNTIF(error_amount < 5)      AS predictions_within_5_dollars
FROM `taxi_model.batch_predictions`