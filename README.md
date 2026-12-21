<h1 align="center">Cardiac Risk Stratification &amp; Data Warehousing Pipeline</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-3776AB?style=flat-square&amp;logo=python&amp;logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/SQL-MySQL-4479A1?style=flat-square&amp;logo=mysql&amp;logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/ML-Scikit--Learn%20%7C%20XGBoost-F7931E?style=flat-square&amp;logo=scikitlearn&amp;logoColor=white" alt="ML">
  <img src="https://img.shields.io/badge/Domain-Healthcare%20Analytics-2ea44f?style=flat-square" alt="Domain">
</p>

<p align="center">
  An end-to-end analytics and machine learning pipeline built on the <b>UCI Heart Disease dataset</b> (920 patients across 4 hospitals)&mdash;combining leakage-free data cleaning, a <b>MySQL star-schema warehouse</b>, supervised risk stratification, and multi-site robustness testing.
</p>

<hr>

<h2>Project Overview</h2>

<p>This project demonstrates a complete data warehousing and ML workflow designed for clinical risk analysis:</p>

<ul>
  <li><b>Data Audit &amp; Cleaning:</b> Identifies and resolves placeholder zeros (<code>chol</code>, <code>trestbps</code>) as missing values and drops sparse columns (<code>ca</code>, <code>thal</code> with &gt;50% missingness).</li>
  <li><b>Relational Data Warehousing:</b> Models patient and clinical records into a <b>MySQL star schema</b> (<code>dim_patient</code>, <code>dim_clinical</code>, <code>fact_patient_risk</code>) exposed via an analytics-ready view (<code>vw_ml_dataset</code>).</li>
  <li><b>Leakage-Free Modeling:</b> Trains and compares <b>Logistic Regression</b>, <b>Random Forest</b>, and <b>XGBoost</b> directly from the warehouse view, with imputation and scaling encapsulated inside training-fitted pipelines.</li>
  <li><b>Robustness &amp; Validation:</b> Evaluates performance beyond standard splits using repeated cross-validation, bootstrap confidence intervals, leave-one-hospital-out testing, and recall-oriented threshold tuning.</li>
  <li><b>Dashboard-Ready Persistence:</b> Writes model metrics, predictions, cross-validation logs, site-level breakdowns, and threshold curves back to MySQL for downstream BI reporting.</li>
</ul>

<h2>Key Results (Held-Out Test Set, n = 184)</h2>

<table align="center">
  <thead>
    <tr>
      <th align="left">Model</th>
      <th align="center">Recall</th>
      <th align="center">ROC-AUC</th>
      <th align="center">Precision</th>
      <th align="center">F1-Score</th>
      <th align="center">Accuracy</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="left"><b>Logistic Regression</b></td>
      <td align="center">0.804</td>
      <td align="center">0.862</td>
      <td align="center"><b>0.796</b></td>
      <td align="center">0.800</td>
      <td align="center">0.777</td>
    </tr>
    <tr>
      <td align="left"><b>Random Forest</b></td>
      <td align="center">0.824</td>
      <td align="center"><b>0.877</b></td>
      <td align="center">0.764</td>
      <td align="center">0.793</td>
      <td align="center">0.761</td>
    </tr>
    <tr>
      <td align="left"><b>XGBoost</b></td>
      <td align="center"><b>0.843</b></td>
      <td align="center">0.869</td>
      <td align="center">0.782</td>
      <td align="center"><b>0.811</b></td>
      <td align="center"><b>0.783</b></td>
    </tr>
  </tbody>
</table>

<h3>Key Takeaways</h3>

<ul>
  <li><b>Model Parity:</b> Overall predictive performance is statistically close across all three algorithms, with <b>XGBoost</b> leading on Recall (<code>0.843</code>) and F1 (<code>0.811</code>), and <b>Random Forest</b> leading on ROC-AUC (<code>0.877</code>).</li>
  <li><b>Cross-Site Variance:</b> Performance varies more across hospitals than across models&mdash;leave-one-hospital-out ROC-AUC reaches <b>0.85&ndash;0.89</b> on Cleveland and Hungary, compared to <b>0.73&ndash;0.77</b> on Switzerland and VA Long Beach.</li>
  <li><b>Clinical Thresholding:</b> Lowering the decision threshold to target <b>90% recall</b> reduces missed high-risk cases for XGBoost from <b>16 down to 10</b> at the trade-off of a small increase in false positives.</li>
</ul>

<h2>Visual Preview</h2>

<p align="center">
  <img src="Outputs_v2/figures/your_chart_name.png" width="85%" alt="Model Evaluation Preview">
</p>

<h2>Database Architecture</h2>

<p>The warehouse follows a star schema for structured analytics and ML feature extraction:</p>

<ul>
  <li><b>Core Tables:</b> <code>dim_patient</code>, <code>dim_clinical</code>, <code>fact_patient_risk</code></li>
  <li><b>ML Feature View:</b> <code>vw_ml_dataset</code></li>
  <li><b>Model Output Tables:</b> <code>model_results</code>, <code>model_predictions</code>, <code>model_cv_results</code>, <code>model_site_results</code>, <code>model_threshold_results</code></li>
</ul>

<h2>Repository Structure</h2>

<pre><code>Cardiac-Risk-Stratification/
├── Raw Dataset/
│   └── heart_disease_uci.csv
├── SQL/
│   ├── 01_create_database.sql
│   ├── 02_create_schema.sql
│   └── 03_create_views.sql
├── Notebook/
│   └── Cardiac_Risk_Stratification_v2.ipynb
├── Outputs_v2/
│   ├── data/
│   ├── figures/
│   └── results/
├── .env.example
└── requirements.txt</code></pre>

<h2>How to Run</h2>

<ol>
  <li><b>Prerequisites:</b> Install MySQL and ensure the server is running.</li>
  <li><b>Install Dependencies:</b>
    <pre><code>pip install -r requirements.txt</code></pre>
  </li>
  <li><b>Configure Environment:</b> Copy <code>.env.example</code> to <code>.env</code> and add your local MySQL credentials.</li>
  <li><b>Initialize Database:</b> Run <code>SQL/01_create_database.sql</code> (or execute <code>CREATE DATABASE heart_disease_dw;</code> directly in MySQL).</li>
  <li><b>Execute Pipeline:</b> Open <code>Notebook/Cardiac_Risk_Stratification_v2.ipynb</code> and run all cells. Tables and output artifacts are rebuilt automatically on each run.</li>
</ol>

<h2>Limitations &amp; Disclaimer</h2>

<ul>
  <li><b>Target Definition:</b> <code>risk_label</code> indicates the presence of a heart disease diagnosis rather than future incidence risk.</li>
  <li><b>Site Heterogeneity:</b> Patient demographics and recording completeness differ significantly across the four hospitals (e.g., cholesterol is unrecorded for all Switzerland patients), limiting direct generalization to unseen clinical sites.</li>
  <li><b>Educational Use Only:</b> This project is for portfolio and educational purposes; it is not a medical device and must not be used for clinical decision-making.</li>
</ul>

<h2>Future Scope</h2>

<ul>
  <li>Workflow orchestration with <b>Apache Airflow</b></li>
  <li>Environment containerization with <b>Docker</b></li>
  <li>Real-time inference API using <b>FastAPI</b></li>
  <li>Interactive <b>Power BI</b> dashboard connected directly to the MySQL warehouse</li>
</ul>

<h2>Dataset Citation</h2>

<p><b>UCI Heart Disease Dataset</b> &mdash; Janosi, A., Steinbrunn, W., Pfisterer, M., &amp; Detrano, R. Please cite the original authors when using this dataset.</p>
