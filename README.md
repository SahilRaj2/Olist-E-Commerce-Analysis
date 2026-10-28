# Brazilian E-Commerce Data Analysis

## 1\. Project Overview

This project analyzes Brazilian e-commerce data from the Olist marketplace for the period 2016–2018.

The main objective is to understand business performance, customer behavior, seller performance, delivery operations, and customer satisfaction using data analysis and visualization.

The project also explores machine learning to predict customer review scores based on selected order and delivery features.

## 2\. Business Objectives

* Analyze sales and revenue trends.
* Understand customer purchasing behavior.
* Evaluate seller and product category performance.
* Analyze delivery delays and delivery efficiency.
* Identify data quality issues, including missing values and duplicate records.
* Build interactive Power BI dashboards.
* Predict customer review scores using machine learning.

## 3\. Tools and Technologies

* **SQL Server:** Data validation, cleaning, and SQL analysis.
* **Python:** Data preprocessing, exploratory data analysis, and feature engineering.
* **Pandas and NumPy:** Data manipulation and numerical operations.
* **Scikit-learn:** Machine learning model development and evaluation.
* **Imbalanced-learn:** Handling class imbalance using SMOTE.
* **Power BI:** Interactive dashboards and business reporting.
* **Streamlit:** Web application for customer review score prediction.
* **VS Code:** Python analysis and model experimentation.

## 4\. Project Folder Structure

* `EDAs and Predictive Modelling.ipynb` – Exploratory data analysis, feature engineering, and machine learning.
* `PowerBI\_Dashboards.pbix` – Interactive business dashboards.
* `SQL\_Codes.sql` – SQL queries for data validation, cleaning, and analysis.
* `Presentation.pptx` – Final project presentation.
* `review\_prediction\_app/` – Streamlit web application and saved machine learning files.
* `README.md` – Project overview, tools, workflow, and instructions.

## 5\. Project Workflow

1. Understand the business context and objectives.
2. Inspect the nine relational tables.
3. Validate data quality using SQL Server.
4. Clean and prepare the data for analysis.
5. Perform exploratory data analysis using Python.
6. Create business KPIs and visualizations.
7. Develop interactive Power BI dashboards.
8. Train and evaluate a Logistic Regression model for review score prediction.
9. Develop a Streamlit application to demonstrate predictions.
10. Present findings and recommendations.

## 6\. Machine Learning

A multiclass Logistic Regression model is used to predict customer review scores from 1 to 5.

The workflow includes feature engineering, feature scaling, feature selection, handling class imbalance using SMOTE, and model evaluation.

The selected features include order items, freight, payment, product categories, delivery information, seller information, and selected customer state indicators.

The model is intended for demonstration and should be evaluated carefully before real-world use.

## 7\. How to Run the Streamlit Application

1. Install the required Python libraries.
2. Open the `Python\_Codes\_App/` folder in the terminal.
3. Ensure that `app.py` and the required saved model files are present.
4. Run the following command:

   streamlit run app.py

The application opens in a browser and allows users to enter order details to obtain a predicted customer review score.

## 8\. Expected Deliverables

* Data quality checks and SQL scripts.
* Cleaned and analyzed data.
* Exploratory data analysis and visualizations.
* Interactive Power BI dashboards.
* Machine learning model and Streamlit application.
* Final project presentation and recommendations.

## 9\. Conclusion

This project demonstrates how SQL, Python, Power BI, and machine learning can be used together to analyze e-commerce data, identify business trends, and support data-driven decision-making.

