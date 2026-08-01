SELECT
  CASE
    WHEN error_amount < 1  THEN 'Under $1 error'
    WHEN error_amount < 2  THEN '$1 - $2 error'
    WHEN error_amount < 5  THEN '$2 - $5 error'
    WHEN error_amount < 10 THEN '$5 - $10 error'
    ELSE 'Over $10 error'
  END AS accuracy_bucket,
  COUNT(*) AS num_predictions,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM `taxi_model.batch_predictions`
GROUP BY accuracy_bucket
ORDER BY MIN(error_amount)