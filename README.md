# customer-churn-prediction
End-to-end customer churn prediction using SQL, Python, statistics, and machine learning
# Customer Churn Prediction

## Problem Statement
Customer churn is a major concern for banks and fintech companies, as acquiring new customers is significantly more expensive than retaining existing ones.  
This project aims to identify key drivers of churn and build a baseline machine learning model to predict customers likely to leave.

## Dataset
- 10,000 banking customers
- Features include demographics, account details, product usage, and engagement
- Target variable: `churn` (1 = churned, 0 = retained)

## Tech Stack
- Python, Pandas, NumPy
- PostgreSQL, SQL
- Matplotlib, Seaborn
- Scikit-learn
- Jupyter Notebook

## Project Workflow
1. **SQL Analysis**
   - Calculated overall churn rate (~20%)
   - Analyzed churn by geography, activity status, product usage, and balance
2. **Exploratory Data Analysis (EDA)**
   - Visualized churn trends across key features
3. **Statistical Validation**
   - Chi-square tests for categorical variables
   - T-test for balance comparison
4. **Machine Learning**
   - Built baseline Logistic Regression model
   - Used preprocessing pipeline with one-hot encoding
5. **Model Interpretation**
   - Analyzed feature coefficients to understand churn drivers

## Key Insights
- Geography (Germany) is the strongest predictor of churn
- Inactive customers churn significantly more than active users
- Customers with more products are less likely to churn
- Balance alone does not guarantee customer retention

## Model Performance
- Accuracy: ~82%
- Recall (Churn): ~22%
- Recall identified as a key improvement area due to class imbalance

## Conclusion
This project demonstrates an end-to-end data science workflow, combining SQL, statistics, and machine learning to generate actionable business insights.
