-- Star schema for the Cardiac Risk Stratification warehouse (v2).
-- Safe to re-run: it drops and recreates everything, so old data never lingers.
USE heart_disease_dw;

DROP VIEW  IF EXISTS vw_ml_dataset;
DROP TABLE IF EXISTS model_predictions;
DROP TABLE IF EXISTS model_results;
DROP TABLE IF EXISTS fact_patient_risk;
DROP TABLE IF EXISTS dim_clinical;
DROP TABLE IF EXISTS dim_patient;

CREATE TABLE dim_patient (
    patient_id  INT PRIMARY KEY,
    age         INT,
    sex         VARCHAR(50),
    source_site VARCHAR(50)
);

CREATE TABLE dim_clinical (
    clinical_id INT AUTO_INCREMENT PRIMARY KEY,
    cp          VARCHAR(100),
    restecg     VARCHAR(100),
    slope       VARCHAR(100)
);

-- One row per patient. NULL means "not recorded" (no imputation is stored in the warehouse).
CREATE TABLE fact_patient_risk (
    patient_id  INT,
    clinical_id INT,
    trestbps    FLOAT NULL,
    chol        FLOAT NULL,
    fbs         TINYINT NULL,
    thalch      FLOAT NULL,
    exang       TINYINT NULL,
    oldpeak     FLOAT NULL,
    risk_label  INT NOT NULL,
    PRIMARY KEY (patient_id, clinical_id),
    FOREIGN KEY (patient_id)  REFERENCES dim_patient(patient_id)  ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (clinical_id) REFERENCES dim_clinical(clinical_id) ON DELETE CASCADE ON UPDATE CASCADE
);
