SELECT
  '500,000'                                          AS training_rows,
  '10,000'                                           AS prediction_rows,
  ROUND(AVG(actual_fare), 2)                         AS avg_actual_fare,
  ROUND(AVG(predicted_fare), 2)                      AS avg_predicted_fare,
  ROUND(AVG(error_amount), 2)                        AS avg_error_in_dollars,
  ROUND(COUNTIF(error_amount < 5) * 100.0 / COUNT(*), 1) AS pct_within_5_dollars
FROM `taxi_model.batch_predictions`