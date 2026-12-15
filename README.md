# Credit-Card-Fraud-Detection-Analysis
End-to-end credit card fraud detection and data analysis using Python, Machine Learning, SQL, and Power BI.
# Credit Card Fraud Detection & Analysis

## Project Overview
An end-to-end data analytics and machine learning project focused on identifying fraudulent credit card transactions and discovering patterns in transaction data.

The project uses Python, Machine Learning, SQL, and Power BI to analyze transaction behavior, compare classification models, and present meaningful business insights.

## Objectives
- Analyze credit card transaction data.
- Identify fraudulent transaction patterns.
- Handle missing values and duplicate records.
- Build and evaluate machine learning models.
- Perform SQL-based data analysis.
- Create an interactive Power BI dashboard.

## Tools & Technologies
- **Python:** Data cleaning, analysis, and visualization
- **Pandas & NumPy:** Data manipulation
- **Matplotlib & Seaborn:** Data visualization
- **Scikit-learn:** Machine learning
- **SQLite:** SQL analysis
- **Power BI:** Dashboard development
- **GitHub:** Project documentation and version control

## Dataset
The project uses the Credit Card Fraud Detection dataset from Kaggle.

- Original transactions: 284,807
- Transactions after duplicate removal: 283,726
- Fraudulent transactions: 473
- Legitimate transactions: 283,253
- Features: 30
- Target column: Class

## Machine Learning Models
The following models were developed and evaluated:

1. Logistic Regression
2. Decision Tree
3. Random Forest

Evaluation metrics include:
- Precision
- Recall
- F1-score
- Average Precision
- Confusion Matrix

Random Forest achieved the strongest overall balance in the initial model comparison.

## SQL Analysis
SQL was used to investigate:
- Total transaction count
- Fraudulent and legitimate transaction counts
- Fraud percentage
- Average transaction amount by type
- Fraud distribution by amount range
- Highest-value fraudulent transactions
- Fraud distribution across time intervals

See `Fraud Analysis Queries.sql` for the queries.

## Key Insights
- Fraudulent transactions represent approximately 0.17% of the cleaned dataset.
- The average fraudulent transaction amount was 123.87.
- The average legitimate transaction amount was 88.41.
- Most fraudulent transactions in this dataset were below 50.

## Power BI Dashboard
An interactive dashboard was developed to present transaction distribution, fraud percentage, transaction amounts, and fraud trends.
![Power BI Dashboard](visualizations/Power%20BI%20Dashboard.png)
## Project Structure

```text
Credit Card Fraud Detection Analysis/
│
├── dataset/
│   └── creditcard_cleaned.csv (not uploaded)
│
├── models/
│   └── Trained ML models (stored locally)
│
├── notebooks/
│   └── Fraud_Detection_Analysis.ipynb
│
├── sql/
│   └── Fraud Analysis Queries.sql
│
├── visualizations/
│   ├── fraud_distribution.png
│   ├── amount_distribution.png
│   ├── amount_comparison.png
│   ├── transaction_time.png
│   ├── correlation_heatmap.png
│   ├── confusion_matrix.png
│   ├── precision_recall_curve.png
│   ├── model_comparison.png
│   ├── random_forest_confusion_matrix.png
│   ├── threshold_comparison.png
│   └── Power BI Dashboard.png
│
├── README.md
├── requirements.txt
└── .gitignore
```

## Future Improvements
- Improve model evaluation using a separate validation set.
- Explore additional feature engineering techniques.
- Optimize classification thresholds.
- Deploy the model through a simple web application.

## Author
Aairah Moin
