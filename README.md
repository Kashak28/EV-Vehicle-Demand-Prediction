# 🚗 EV Vehicle Demand Prediction | Python, SQL, MySQL & Machine Learning

## 📌 Project Overview

EV Vehicle Demand Prediction is a data-driven Machine Learning project that forecasts future Electric Vehicle (EV) adoption using historical EV registration data.

The project integrates Python-based data processing, ETL operations, MySQL database management, exploratory data analysis, feature engineering, and time-series forecasting using Random Forest Regression.

SQL queries are used for data exploration, aggregation, date-based analysis, yearly EV growth calculations, and county-level EV adoption analysis.

The trained model is deployed through a FastAPI REST API and hosted on Render with interactive Swagger documentation.

---

## 🚀 Features

* Python-based data ingestion and ETL operations
* MySQL database integration and management
* SQL-based data exploration and aggregation
* Date-based and county-level EV analysis
* Year-over-year EV growth analysis using SQL
* Data cleaning and preprocessing
* Exploratory Data Analysis (EDA)
* Outlier detection and treatment using IQR
* Time-series feature engineering
* Lag feature creation
* Rolling statistics and trend analysis
* Growth rate calculation
* Random Forest Regression model
* Hyperparameter tuning using RandomizedSearchCV
* Model evaluation using MAE, RMSE, and R² Score
* 36-month EV demand forecasting
* Feature importance visualization
* FastAPI REST API deployment
* Cloud deployment on Render
* Interactive Swagger API documentation

---

## 📊 Dataset

The dataset contains historical EV registration information including:

* County
* State
* Date
* Battery Electric Vehicles (BEVs)
* Plug-in Hybrid Electric Vehicles (PHEVs)
* Electric Vehicle Total
* Non-Electric Vehicle Total
* Total Vehicles
* Percent Electric Vehicles

---

## ⚙️ Technologies Used

* **Programming:** Python, SQL
* **Database:** MySQL
* **Data Processing:** Pandas, NumPy
* **Data Engineering:** ETL, SQLAlchemy, PyMySQL
* **Machine Learning:** Scikit-learn, Random Forest Regression
* **Visualization:** Matplotlib
* **API Development:** FastAPI, Uvicorn
* **Tools & Platforms:** Git, GitHub, Jupyter Notebook, Render

---
## 🗄️ SQL & Database Analysis

Integrated MySQL database management and SQL-based analytical queries into the EV forecasting project.

### Database Operations
* Created the `ev_demand_db` database and structured tables.
* Imported EV registration records into MySQL.
* Used SQL queries to inspect table structures and verify imported records.

### SQL Analysis
* Performed data exploration using SELECT, COUNT, MIN and MAX.
* Applied aggregate functions such as SUM and GROUP BY.
* Performed date conversion and date-based EV analysis using STR_TO_DATE().
* Used Common Table Expressions (CTEs) for structured analytical queries.
* Implemented window functions using LAG() to calculate year-over-year EV growth.
* Analyzed county-level EV adoption percentages.

### Python-MySQL Integration
* Established Python-to-MySQL connectivity using SQLAlchemy and PyMySQL.
* Implemented CSV data ingestion and column mapping using Pandas.
* Applied numeric data conversion and duplicate-import validation before loading records into MySQL.

**SQL Scripts:** [View SQL Analysis](./sql/)
---

## 🧠 Machine Learning Pipeline

1. Load and preprocess dataset
2. Handle missing values
3. Detect and cap outliers using IQR
4. Convert and validate data types
5. Perform feature engineering
6. Generate lag features
7. Calculate rolling averages
8. Compute growth metrics
9. Train Random Forest Regressor
10. Hyperparameter tuning with RandomizedSearchCV
11. Evaluate model performance
12. Forecast future EV demand
13. Save trained model using Joblib
14. Serve predictions through FastAPI

---

## 📈 Model Features

### Input Features

* months_since_start
* county_encoded
* ev_total_lag1
* ev_total_lag2
* ev_total_lag3
* ev_total_roll_mean_3
* ev_total_pct_change_1
* ev_total_pct_change_3
* ev_growth_slope

### Target Variable

* Electric Vehicle (EV) Total

---

## 📊 Model Evaluation

The model is evaluated using:

* Mean Absolute Error (MAE)
* Root Mean Squared Error (RMSE)
* R² Score

---

## 🏆 Project Outcomes

* Built a Random Forest Regression model for EV demand forecasting.
* Engineered lag-based and rolling-window features to improve predictive performance.
* Forecasted EV adoption trends for the next 36 months.
* Developed a FastAPI REST API for real-time predictions.
* Successfully deployed the model on Render.
* Enabled API testing through interactive Swagger documentation.
* Integrated Python with MySQL using SQLAlchemy and PyMySQL.
* Performed SQL-based EV analysis using aggregations, CTEs and window functions.
* Calculated year-over-year EV growth and county-level EV adoption metrics.

---

## 🌍 Live Deployment

### Live API

https://ev-forecast-api.onrender.com

### Swagger Documentation

https://ev-forecast-api.onrender.com/docs

### GitHub Repository

https://github.com/Kashak28/EV-Vehicle-Demand-Prediction

---

## 🌐 API Endpoints

### Home Endpoint

```http
GET /
```

Returns API status.

### Prediction Endpoint

```http
POST /predict
```

### Example Request

```json
{
  "months_since_start": 97.0,
  "county_encoded": 270.0,
  "ev_total_lag1": 1.0,
  "ev_total_lag2": 1.0,
  "ev_total_lag3": 1.0,
  "ev_total_roll_mean_3": 1.0,
  "ev_total_pct_change_1": 0.0,
  "ev_total_pct_change_3": 0.0,
  "ev_growth_slope": 1.0
}
```

### Example Response

```json
{
  "predicted_ev_count": 1
}
```

---

## 📂 Project Structure

```text
EV-Vehicle-Demand-Prediction/
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_preview.sql
│   ├── 03_ev_data_analysis.sql
│   ├── 04_yearly_growth_analysis.sql
│   └── README.md
│
├── EV_Adoption_Forecasting.ipynb
├── import_ev_data.py
├── app.py
├── forecasting_ev_model.pkl
├── requirements.txt
├── preprocessed_ev_data.csv
└── README.md
```

---

## ▶️ Installation & Setup

### Clone Repository

```bash
git clone https://github.com/Kashak28/EV-Vehicle-Demand-Prediction.git
cd EV-Vehicle-Demand-Prediction
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Run FastAPI Server

```bash
uvicorn app:app --reload
```

### Open Swagger UI

```text
http://127.0.0.1:8000/docs
```

---

## 💡 Future Improvements

* Accept county names instead of encoded values
* Build an interactive Streamlit dashboard
* Integrate real-time EV registration data
* Add charging station and population data for improved forecasting
* Deploy on Azure Cloud for enterprise-scale usage

---

## 📌 Real-World Applications

* Government EV policy planning
* Charging infrastructure development
* Power grid demand forecasting
* Automotive market analysis
* Smart city planning
* Sustainable transportation research

---

## 👨‍💻 Author

**Kashak Tripathi**

B.Tech Computer Science & Engineering, PSIT Kanpur

Python | SQL | MySQL | ETL | Data Engineering | Machine Learning
