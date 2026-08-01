# 🚕 Predictive Analytics with BigQuery ML
### NYC Taxi Fare Prediction | Google Cloud Platform | BigQuery ML

[![Google Cloud](https://img.shields.io/badge/Google_Cloud-BigQuery-4285F4?style=flat&logo=google-cloud)](https://cloud.google.com/bigquery)
[![ML Model](https://img.shields.io/badge/ML-Boosted_Trees-orange)](https://cloud.google.com/bigquery-ml/docs)
[![Dataset](https://img.shields.io/badge/Dataset-30M+_Trips-green)](https://console.cloud.google.com/bigquery?p=bigquery-public-data&d=new_york_taxi_trips)
[![Accuracy](https://img.shields.io/badge/Accuracy-60%25_within_%241-brightgreen)]()

---

## 📌 Project Overview

Built a complete **end-to-end predictive analytics pipeline** entirely inside Google BigQuery using only SQL — no Python, no external ML frameworks. The pipeline analyzes **30 million+ NYC Yellow Taxi trips**, trains two ML models using BigQuery ML, and runs **batch fare predictions** on 10,000 trips with ~60% of predictions within $1 error.

> **Key highlight:** All ML model training, evaluation, and prediction is done using SQL `CREATE MODEL` and `ML.PREDICT` statements — demonstrating that powerful ML is accessible directly within a data warehouse.

---

## 🎯 Objectives

- Analyze large-scale real-world taxi data to extract business insights
- Identify key features that influence taxi fares
- Train and compare ML models using only SQL syntax
- Deploy a batch prediction pipeline and evaluate real-world accuracy
- Visualize results directly in BigQuery Studio

---

## 🏗️ Project Structure

```
bigquery-ml-taxi-prediction/
│
├── phase2_analysis/
│   ├── P2_01_Raw_Data_Preview.sql
│   ├── P2_02_Total_Trips_Date_Range.sql
│   ├── P2_03_Data_Quality_Check.sql
│   ├── P2_04_Clean_Data_Preview.sql
│   ├── P2_05_Fare_By_Hour.sql
│   ├── P2_06_Fare_By_Day.sql
│   ├── P2_07_Fare_By_Passenger.sql
│   ├── P2_08_Distance_vs_Fare.sql
│   └── P2_09_Monthly_Volume.sql
│
├── phase3_model/
│   ├── P3_01_Create_Dataset.sql
│   ├── P3_02_Verify_Clean_Table.sql
│   ├── P3_03_Table_Stats.sql
│   ├── P3_04_Train_Linear_Regression.sql
│   ├── P3_05_Train_Boosted_Trees.sql
│   ├── P3_06_Training_Loss_Check.sql
│   ├── P3_07_Feature_Importance.sql
│   ├── P3_08_Model_Weights.sql
│   └── P3_09_Test_Prediction.sql
│
├── phase4_predictions/
│   ├── P4_01_Evaluate_Linear.sql
│   ├── P4_02_Evaluate_Boosted.sql
│   ├── P4_03_Model_Comparison.sql
│   ├── P4_04_Create_Batch_Predictions.sql
│   ├── P4_05_Batch_Prediction_Analysis.sql
│   ├── P4_06_Scenario_Predictions.sql
│   ├── P4_07_Accuracy_Distribution.sql
│   └── P4_08_Final_Project_Summary.sql
│
└── results/
    ├── num_predictions_percentage_by_accuracy_bucket.png
    ├── predicted_fare_by_scenario.png
    └── Screenshot_final_summary.png
```

---

## 📊 Dataset

| Property | Detail |
|----------|--------|
| Source | `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2022` |
| Total Records | 30 million+ taxi trips |
| Training Rows | 500,000 (cleaned) |
| Prediction Rows | 10,000 |
| Time Period | Full Year 2022 |
| Key Features Used | `trip_distance`, `passenger_count`, `pickup_hour`, `pickup_dayofweek`, `pickup_month` |
| Target Variable | `fare_amount` |

---

## 🔄 Pipeline — 4 Phases

### Phase 1 — Setup
- Created Google Cloud project
- Accessed NYC Taxi public dataset on BigQuery
- Verified 30M+ records with a COUNT query

### Phase 2 — Data Analysis & Visualization
- Checked data quality: null values, zero/negative fares
- Analyzed fare patterns by hour, day, passenger count, distance, and month
- Key findings:
  - **Trip distance** = strongest predictor of fare
  - **Late night hours (11PM–2AM)** = highest average fares
  - **Weekends** = slightly higher fares than weekdays
  - Filtered out bad data: fares >$300, distance >100 miles, impossible passenger counts

### Phase 3 — Model Training with BigQuery ML
```sql
-- Linear Regression
CREATE OR REPLACE MODEL `taxi_model.fare_prediction_linear`
OPTIONS(model_type = 'linear_reg', input_label_cols = ['fare_amount'], ...)

-- Boosted Trees (XGBoost-style)
CREATE OR REPLACE MODEL `taxi_model.fare_prediction_boosted`
OPTIONS(model_type = 'boosted_tree_regressor', input_label_cols = ['fare_amount'], ...)
```
- Trained on 500,000 clean trips
- `AUTO_SPLIT` used for automatic train/test splitting
- Training loss decreased steadily across 50 iterations ✅

### Phase 4 — Evaluation & Batch Predictions
- Evaluated both models with `ML.EVALUATE()`
- Boosted Trees outperformed Linear Regression on R² score
- Ran `ML.PREDICT()` on 10,000 trips to create `batch_predictions` table
- Tested 5 real-world scenarios with instant fare predictions

---

## 📈 Results

### Model Accuracy Distribution (10,000 Predictions)

| Accuracy Bucket | Count | % of Predictions |
|----------------|-------|-----------------|
| ✅ Under $1 error | ~5,800 | ~58% |
| ✅ $1 – $2 error | ~2,100 | ~21% |
| ✅ $2 – $5 error | ~1,200 | ~12% |
| ⚠️ $5 – $10 error | ~600 | ~6% |
| ❌ Over $10 error | ~300 | ~3% |

> **79%+ of predictions were within $2 of the actual fare** ✅

### Scenario Predictions

| Scenario | Predicted Fare |
|----------|---------------|
| 1 mile, 1 passenger, morning rush | ~$7 |
| 5 miles, 2 passengers, afternoon | ~$18 |
| 10 miles, 4 passengers, late night | ~$32 |
| 15 miles, 1 passenger, weekend morning | ~$46 |
| 20 miles, 6 passengers, Friday night | ~$55 |

Fares scale correctly with distance — confirms model learned real-world patterns ✅

### Pipeline Performance
- Batch prediction query: **completed in 1.4 seconds** on 10K records
- Final summary query: **completed in 198ms** on 10K records

---

## 🛠️ Tech Stack

| Tool | Usage |
|------|-------|
| **Google BigQuery** | Data warehouse + SQL engine |
| **BigQuery ML** | `CREATE MODEL`, `ML.EVALUATE`, `ML.PREDICT` |
| **BigQuery Studio** | Query editor + built-in visualization |
| **SQL** | 100% of analysis, training, and prediction |
| **Google Cloud Platform** | Free tier — $0 cost |

---

## 💡 Key SQL Concepts Demonstrated

- `CREATE OR REPLACE TABLE` — data pipeline tables
- `CREATE OR REPLACE MODEL` — ML model training in SQL
- `ML.EVALUATE()` — model performance metrics
- `ML.PREDICT()` — batch and single-row predictions
- `ML.TRAINING_INFO()` — training loss per iteration
- `ML.GLOBAL_EXPLAIN()` — feature importance
- `ML.WEIGHTS()` — model coefficients
- `EXTRACT()` — time-based feature engineering
- `COUNTIF()`, `UNION ALL`, `CASE WHEN` — analytical SQL

---

## 🚀 How to Reproduce

1. Open [Google BigQuery Console](https://console.cloud.google.com/bigquery)
2. Create a dataset called `taxi_model` in your project
3. Run all SQL files in order: Phase 2 → Phase 3 → Phase 4
4. View results in the BigQuery results panel
5. Use **Explore Data** button to visualize charts

> ✅ Entire project runs on BigQuery **free tier** — no cost involved

---

## 📋 Business Insights

1. **Trip distance drives 80%+ of fare variance** — most important feature by far
2. **Peak fare hours: 11PM–5AM** — 23% higher than daytime average
3. **Highest volume months: March–June** — spring travel surge
4. **Passenger count has minimal fare impact** — pricing is distance-based
5. **Model can predict fares in milliseconds** — production-ready pipeline

---

## 👤 Author

**Varun Kumar**
B.Tech CSE (AI & ML) | Kurukshetra University ACE
GitHub: [@kumarvarun3162](https://github.com/kumarvarun3162)

---

## 📄 License

This project uses Google's public BigQuery dataset under Google Cloud's public data terms.
Project code and SQL queries are open for educational use.