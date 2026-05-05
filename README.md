# Credit Card Fraud Detection

## Project Overview
A complete end-to-end machine learning project to detect fraudulent credit card transactions using Python, SQL, and Power BI.

## Problem Statement
Credit card fraud causes billions in losses annually. This project builds a classification model to detect fraud from anonymized transaction data — addressing the core challenge of severe class imbalance (0.17% fraud rate).

## Dataset
- Source: Kaggle — MLG-ULB Credit Card Fraud Detection
- Rows: 284,807 transactions
- Fraud cases: 492 (0.17%)
- Features: V1-V28 (PCA transformed), Amount, Time

## Tech Stack
- **Language:** Python 3.14
- **Database:** MySQL
- **Libraries:** Pandas, NumPy, Scikit-learn, XGBoost, Imbalanced-learn, Matplotlib, Seaborn, SQLAlchemy
- **Visualization:** Power BI

## Project Structure

```
credit-card-fraud-detection/
├── data/
│   ├── raw/                    ← original dataset
│   └── processed/              ← cleaned + exported CSVs
├── sql/
│   └── 01_analysis_queries.sql ← business queries
├── notebooks/
│   ├── 01_eda.ipynb            ← exploratory data analysis
│   ├── 02_preprocessing.ipynb  ← scaling, SMOTE, splitting
│   └── 03_model_training.ipynb ← model training + comparison
├── models/
│   └── best_model.pkl          ← saved Random Forest model
├── powerbi/
│   └── fraud_dashboard.pbix    ← Power BI dashboard
├── reports/
│   └── screenshots/            ← all visuals
└── README.md
```

## Key Findings from EDA
- Severe class imbalance — 1 in 578 transactions is fraud
- Fraud transactions have lower median amount (€9.25) vs legit (€22)
- V17, V14, V12 show strongest correlation with fraud
- Fraud activity continues during nighttime — no sleep pattern

## Handling Class Imbalance
Used SMOTE (Synthetic Minority Oversampling Technique) to balance training data:
- Before: 394 fraud vs 227,451 legit
- After: 227,451 fraud vs 227,451 legit

## Model Comparison

| Model | Precision | Recall | F1 Score | ROC-AUC |
|-------|-----------|--------|----------|---------|
| Logistic Regression | 0.06 | 0.92 | 0.10 | 0.95 |
| XGBoost | 0.71 | 0.86 | 0.78 | 0.93 |
| **Random Forest** | **0.85** | **0.81** | **0.83** | **0.90** |

## Final Model: Random Forest
- Highest F1 Score (0.83)
- Best Precision (0.85) — only 1 in 7 alerts is a false alarm
- Catches 8 out of 10 actual fraud cases

## Top Features
V14 is the strongest fraud indicator, followed by V4, V10, V12, V11.

## Power BI Dashboard
Two-page interactive dashboard:
- **Page 1:** Fraud overview — transaction distribution, amount patterns, time analysis
- **Page 2:** Model comparison — metrics table, feature importance, insights

## SQL Analysis
Business queries written in MySQL covering:
- Fraud rate calculation
- Amount distribution by class
- Fraud by amount range
- Top fraud transactions
- Fraud rate by hour

## How to Run
1. Clone the repo
2. Install dependencies: `pip install -r requirements.txt`
3. Run notebooks in order: 01 → 02 → 03
4. Open `powerbi/fraud_dashboard.pbix` in Power BI Desktop

## Author
Harsh Vardhan  
[GitHub](https://github.com/HarshVardhan-07) | [LinkedIn](https://www.linkedin.com/in/harsh-vardhan-486802204/)
