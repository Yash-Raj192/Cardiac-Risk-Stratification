USE heart_disease_dw;

DROP VIEW IF EXISTS vw_ml_dataset;

-- Flat, analysis-ready view: the machine learning step and Power BI both read from here.
CREATE VIEW vw_ml_dataset AS
SELECT  p.patient_id, p.age, p.sex, p.source_site,
        c.cp, c.restecg, c.slope,
        f.trestbps, f.chol, f.fbs, f.thalch, f.exang, f.oldpeak,
        f.risk_label
FROM fact_patient_risk f
JOIN dim_patient  p ON p.patient_id  = f.patient_id
JOIN dim_clinical c ON c.clinical_id = f.clinical_id;
