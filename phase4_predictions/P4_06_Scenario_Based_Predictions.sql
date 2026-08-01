SELECT
  scenario,
  predicted_fare_amount AS predicted_fare
FROM ML.PREDICT(
  MODEL taxi_model.fare_prediction_boosted,
  (
    SELECT
      '1 mile, 1 passenger, morning rush' AS scenario,
      CAST(1.0 AS NUMERIC) AS trip_distance,
      1 AS passenger_count,
      8 AS pickup_hour,
      2 AS pickup_dayofweek,
      6 AS pickup_month

    UNION ALL

    SELECT
      '5 miles, 2 passengers, afternoon',
      CAST(5.0 AS NUMERIC),
      2,
      14,
      3,
      6

    UNION ALL

    SELECT
      '10 miles, 4 passengers, late night',
      CAST(10.0 AS NUMERIC),
      4,
      23,
      7,
      6

    UNION ALL

    SELECT
      '15 miles, 1 passenger, weekend morning',
      CAST(15.0 AS NUMERIC),
      1,
      10,
      1,
      6

    UNION ALL

    SELECT
      '20 miles, 6 passengers, Friday night',
      CAST(20.0 AS NUMERIC),
      6,
      22,
      6,
      6
  )
);