<h1 align="center">Cardiac Risk Stratification & Data Warehousing Pipeline</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-3776AB?style=flat-square" alt="Python">
  <img src="https://img.shields.io/badge/SQL-MySQL-4479A1?style=flat-square" alt="MySQL">
  <img src="https://img.shields.io/badge/ML-Scikit--Learn%20%7C%20XGBoost-F2C811?style=flat-square" alt="ML">
  <img src="https://img.shields.io/badge/Domain-Healthcare%20Analytics-2ea44f?style=flat-square" alt="Domain">
</p>

---

## Project Overview

This project builds an end-to-end **cardiac risk stratification and star-schema warehousing pipeline (v2)** on the **UCI Heart Disease dataset** (920 patients across Cleveland, Hungary, Switzerland, and VA Long Beach), pairing leakage-safe SQL views with supervised ML evaluation and recall-oriented threshold tuning.

The workflow covers:
- **Data Audit & Cleaning** in Python (handling missingness, placeholder zeros, and target mapping without leakage)
- **Relational Warehousing** in MySQL (`dim_patient`, `dim_clinical`, `fact_patient_risk`, and `vw_ml_dataset`)
- **Model Validation & Thresholding** (Logistic Regression, Random Forest, XGBoost, CV, bootstrap CIs, hospital holdouts)

---

## Key Results Preview

<!-- Replace with actual relative paths from Outputs_v2/ once verified in the repo -->
![Model Comparison](Outputs_v2/model_comparison.png)

| Model | ROC-AUC (Test) | Recall (@0.50) | F1 (@0.50) | Notes |
| :--- | :---: | :---: | :---: | :--- |
| Logistic Regression | — | — | — | Baseline |
| Random Forest | 0.8771 | — | — | Highest test ROC-AUC |
| XGBoost | — | 0.8431 | 0.8113 | Highest default F1/Recall; 0.9020 recall @0.37 |

---

## Repository Structure

- `SQL/` — Schema and view scripts (`02_create_schema.sql`, `03_create_views.sql`)
- `Outputs_v2/` — Exported evaluation charts and artifacts
- `.gitignore` — Excludes `.env`, local caches, and machine-specific paths
