# Cardiac Risk Stratification & Data Warehousing Pipeline
<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-3776AB?style=flat-square" alt="Python">
  <img src="https://img.shields.io/badge/SQL-MySQL-4479A1?style=flat-square" alt="MySQL">
  <img src="https://img.shields.io/badge/ML-Scikit--Learn%20%7C%20XGBoost-F2C811?style=flat-square" alt="ML">
  <img src="https://img.shields.io/badge/Domain-Healthcare%20Analytics-2ea44f?style=flat-square" alt="Domain">
</p>

An end-to-end pipeline on the UCI Heart Disease dataset (920 patients, 4 hospitals): data audit and cleaning, a MySQL star-schema warehouse, leakage-free machine learning, and a robustness analysis.

## What it does
1. **Audit and clean** the raw data. Placeholder zeros in `chol` / `trestbps` are treated as "not recorded", and `ca` / `thal` are dropped (over 50% missing).
2. **Load a MySQL star schema**: `dim_patient`, `dim_clinical`, `fact_patient_risk`, plus the flat view `vw_ml_dataset`.
3. **Train three models** (Logistic Regression, Random Forest, XGBoost) reading from the warehouse view. Imputation and scaling happen inside a pipeline fitted on training data only, so there is no leakage.
4. **Evaluate** with Recall, ROC-AUC, Precision, F1 and Accuracy, plus repeated cross-validation, bootstrap confidence intervals, leave-one-hospital-out testing and a recall-tuned decision threshold.
5. **Write results back** to MySQL (`model_results`, `model_predictions`, `model_cv_results`, `model_site_results`, `model_threshold_results`) for dashboarding.

## Project structure
```
Raw Dataset/    heart_disease_uci.csv
SQL/            01_create_database.sql, 02_create_schema.sql, 03_create_views.sql
Notebook/       Cardiac_Risk_Stratification_v2.ipynb
Outputs_v2/     data/, figures/, results/
.env.example    template for database credentials
```

## How to run
1. Install MySQL and start the server.
2. `pip install -r requirements.txt`
3. Copy `.env.example` to `.env` and put in your MySQL credentials.
4. Create the database once: `CREATE DATABASE heart_disease_dw;` (or run `SQL/01_create_database.sql`).
5. Open `Notebook/Cardiac_Risk_Stratification_v2.ipynb` and run all cells. The tables are rebuilt on each run.

## Results (held-out test set, 184 patients)
| Model | Recall | ROC-AUC | Precision | F1 | Accuracy |
|---|---|---|---|---|---|
| Logistic Regression | 0.804 | 0.862 | 0.796 | 0.800 | 0.777 |
| Random Forest | 0.824 | 0.877 | 0.764 | 0.793 | 0.761 |
| XGBoost | 0.843 | 0.869 | 0.782 | 0.811 | 0.783 |

The models are statistically close. Performance varies more between hospitals than between models: ROC-AUC on a held-out hospital is about 0.85-0.89 for Cleveland and Hungary but about 0.73-0.77 for Switzerland and VA Long Beach. Lowering the decision threshold to target 90% recall cuts missed high-risk patients (XGBoost: 16 to 10) at the cost of a few extra false alarms.

## Limitations
- `risk_label` means a heart-disease diagnosis is present, not future risk.
- The four hospitals differ heavily in population and data recording (all Switzerland patients lack cholesterol), so results do not transfer cleanly to new sites.
- Educational project. Not a medical device and not for clinical use.

## Dataset
UCI Heart Disease dataset (Janosi, Steinbrunn, Pfisterer, Detrano). Please cite the original source.

## Future scope
Workflow orchestration (Airflow), containerisation (Docker), a prediction API (FastAPI) and a Power BI dashboard on the warehouse.
