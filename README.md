# Credit Risk Analysis & Loan Default Prediction (Currently working on this project)

An end-to-end data analytics and machine learning project to analyse customer credit behaviour, identify default patterns, and predict next-month credit card payment defaults using SQL Server, Python, Machine Learning, and Power BI.

## Project Overview

Credit risk assessment is an important process for financial institutions to evaluate the likelihood of customers failing to meet their payment obligations.

This project analyses historical credit card customer data to identify patterns associated with payment defaults, understand customer repayment behaviour, and develop classification models to predict potential defaults.

The project covers the complete analytics workflow, from data extraction and SQL-based business analysis to Python-driven predictive modelling and interactive Power BI dashboards.

## Business Objectives

- Analyse customer repayment and credit behaviour.
- Identify factors associated with credit card payment defaults.
- Understand the relationship between credit utilization and default rates.
- Examine customer demographics and repayment patterns.
- Develop machine learning models to predict next-month payment defaults.
- Present actionable business insights through an interactive Power BI dashboard.

## Dataset

**Dataset:** Default of Credit Card Clients

**Source:** UCI Machine Learning Repository

**Link:** https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients

**DOI:** https://doi.org/10.24432/C55S3H

| Dataset Attribute | Details |
|---|---|
| Total Records | 30,000 |
| Predictors | 23 |
| Target Variable | DEFAULT_NEXT_MONTH |
| Problem Type | Binary Classification |
| Default Cases | 6,636 |
| Non-Default Cases | 23,364 |

**Target Variable:**
- 0 – No Default
- 1 – Default

The dataset contains customer information, credit limits, repayment status, bill statements, and previous payment amounts.

**License:** Creative Commons Attribution 4.0 International (CC BY 4.0). Appropriate attribution is provided to the original dataset creators.

## Technology Stack

| Technology | Purpose |
|---|---|
| SQL Server | Data storage and business analysis |
| SQL | Data validation, querying and aggregations |
| Python | Data analysis and preprocessing |
| Pandas & NumPy | Data manipulation and feature engineering |
| Matplotlib & Seaborn | Exploratory data visualization |
| Scikit-learn | Machine learning and model evaluation |
| Jupyter Notebook | Interactive analysis |
| Power BI | Interactive dashboards |
| Git & GitHub | Version control and documentation |

## Project Workflow

### 1. Data Collection and Database Setup
- Downloaded the dataset from the UCI Machine Learning Repository.
- Examined the dataset structure and variables.
- Loaded 30,000 records into SQL Server.
- Created the `CreditRiskAnalysis` database and `credit_card_customers` table.

### 2. SQL Business Analysis
Performed business-oriented analysis using SQL Server.

Key analysis areas:
- Overall customer default rate.
- Default rate across credit-limit groups.
- Customer default patterns by age group.
- Repayment status and delinquency analysis.
- Credit utilization analysis.
- Comparison of bill amounts and payment amounts.
- Customer segmentation based on repayment behaviour.

SQL concepts used:
- SELECT, WHERE, GROUP BY and ORDER BY
- CASE statements
- Aggregate functions
- Common Table Expressions (CTEs)
- Subqueries
- Window functions

### 3. Python Data Analysis and EDA
- Inspected data types and dataset dimensions.
- Checked missing values and duplicate records.
- Analysed target class distribution.
- Explored repayment behaviour and customer characteristics.
- Visualized distributions, outliers and correlations.
- Identified patterns associated with payment defaults.

### 4. Feature Engineering
Created additional features to improve the analysis and predictive modelling process.

Examples:
- Credit Utilization
- Total Bill Amount
- Total Payment Amount
- Average Bill Amount
- Average Payment Amount
- Delayed Payment Months
- Maximum Repayment Delay Status

### 5. Machine Learning
Implemented and compared classification algorithms:

- Logistic Regression
- Decision Tree Classifier
- Random Forest Classifier

The models were evaluated using:
- Accuracy
- Precision
- Recall
- F1-score
- ROC-AUC
- PR-AUC
- Confusion Matrix

Special attention was given to class imbalance and the trade-off between identifying actual defaulters and incorrectly flagging non-defaulters.

### 6. Power BI Dashboard
Developed an interactive dashboard to communicate credit risk insights.

Planned dashboard sections:

**Executive Overview**
- Total Customers
- Defaulted Customers
- Overall Default Rate
- Average Credit Limit

**Customer Risk Analysis**
- Default rate by credit-limit group.
- Default rate by age group.
- Credit utilization analysis.
- Repayment behaviour and delinquency trends.

**Model Performance**
- Model comparison.
- Precision and Recall.
- Confusion Matrix.
- ROC-AUC and PR-AUC.

## Repository Structure

```text
Credit-Risk-Default-Prediction/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── sql/
│   ├── 01_data_validation.sql
│   ├── 02_business_analysis.sql
│   └── 03_views.sql
│
├── notebooks/
│   ├── 01_data_cleaning_eda.ipynb
│   ├── 02_feature_engineering.ipynb
│   └── 03_model_training_evaluation.ipynb
│
├── outputs/
│   ├── figures/
│   ├── model_metrics.csv
│   └── test_predictions.csv
│
├── powerbi/
│   └── Credit_Risk_Dashboard.pbix
│
├── docs/
│   ├── data_dictionary.md
│   ├── business_assumptions.md
│   └── model_card.md
│
├── requirements.txt
├── .gitignore
└── README.md
```

## Key Findings

Add your actual findings after completing the analysis.

Examples of areas to investigate:
- Relationship between repayment delays and default rates.
- Default patterns across credit utilization groups.
- Differences in payment behaviour between defaulting and non-defaulting customers.
- Most useful features for predicting payment defaults.
- Comparative performance of classification models.

## Model Results

Update this section after evaluating your models on the held-out test dataset.

| Model | Accuracy | Precision | Recall | F1-score | ROC-AUC | PR-AUC |
|---|---|---|---|---|---|---|
| Logistic Regression | TBD | 0.692 | 0.244 | 0.361 | 0.71 | TBD |
| Decision Tree | TBD | TBD | TBD | TBD | TBD | TBD |
| Random Forest | TBD | 0.535 | 0.519 | 0.527 | 0.76 | TBD |

## How to Run the Project

1. Download the dataset from the UCI Machine Learning Repository.
2. Import the dataset into SQL Server.
3. Execute the SQL scripts in the `sql/` directory.
4. Install the required Python libraries.
5. Run the Jupyter notebooks in sequence.
6. Generate model evaluation results and test predictions.
7. Open the Power BI dashboard in Power BI Desktop.

Install Python dependencies:

```bash
pip install pandas numpy matplotlib seaborn scikit-learn jupyter
```

## Limitations

- The dataset represents historical Taiwanese credit card customers from 2005.
- Historical patterns may not represent current lending behaviour.
- Predictive relationships do not establish causation.
- Model performance depends on data quality, feature selection and classification thresholds.
- This project is intended for educational and analytical purposes, not real-world automated lending decisions.

## Future Improvements

- Experiment with advanced classification algorithms such as XGBoost.
- Apply SHAP for model explainability.
- Perform more detailed fairness and bias analysis.
- Improve model calibration and threshold selection.
- Develop an interactive model prediction application.

## Author

**Faijan Ahamed**

B.Tech – Computer Science & Engineering

Interested in Data Analytics, SQL, Python, Data Engineering and Business Intelligence.

---

**Disclaimer:** This project is developed for educational and portfolio purposes using publicly available historical data. It does not represent an actual financial institution's credit risk assessment system.