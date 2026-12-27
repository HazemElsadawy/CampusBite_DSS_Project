 <div align="center">

# CampusBite DSS 🍽️

### Smart Restaurant Food Preparation Decision Support System

**Smarter Decisions. Better Dining Experience.**

<img src="assets/CampusBite.png" alt="CampusBite DSS Dashboard" width="100%">

<br>

A data-driven Decision Support System that helps university restaurants predict food demand, optimize meal preparation, reduce food waste, and make smarter business decisions.

**Python · SQL · Machine Learning · FastAPI · Streamlit**

</div>

---

## 📌 Overview

**CampusBite DSS** is an intelligent decision support platform designed for university-campus restaurants.

It analyzes sales, customer demand, and supplier data to provide actionable insights and recommendations, helping restaurant managers make better daily food preparation decisions under uncertain demand.

## ✨ Key Features

- **Data Analytics:** Explore sales, revenue, meal popularity, and customer demand.
- **Data Quality Management:** Detect and clean errors in supplier purchasing records.
- **OLAP Analysis:** Perform Roll-up, Drill-down, Slice, and Dice operations.
- **Decision Modeling:** Compare preparation strategies using multiple decision criteria.
- **Demand Prediction:** Classify demand into Low, Normal, and High using Machine Learning.
- **Interactive Dashboard:** Visualize insights and explore decision recommendations.

## 🛠️ Tech Stack

| Category | Technologies |
|---|---|
| Programming | Python |
| Database | SQLite |
| Data Analysis | Pandas, NumPy |
| Machine Learning | Scikit-learn |
| Backend | FastAPI, Pydantic |
| Frontend & Visualization | Streamlit, Plotly |
| Data Querying | SQL |

## 🏗️ System Architecture

The system follows a three-layer architecture:

1. **Data Layer:** SQLite database for storing and managing restaurant data.
2. **Service Layer:** FastAPI backend handles business logic, analytics, and decision models.
3. **Presentation Layer:** Streamlit dashboard displays analytics and recommendations.

## 📊 Project Highlights

| Metric | Value |
|---|---:|
| Daily Sales Records | 8,760 |
| Supplier Orders | 2,120 |
| Injected Data Quality Defects | 225 |
| Analytical SQL Queries | 12 |
| OLAP Operations | 4 |
| Decision Criteria | 4 |
| REST API Endpoints | 15 |

## 🧠 Decision Support

CampusBite DSS evaluates four meal preparation alternatives:

- 50 meals
- 100 meals
- 150 meals
- 200 meals

It compares them using:

- Maximin
- Maximax
- Minimax Regret
- Expected Monetary Value (EMV)

The system also provides sensitivity analysis to examine how changing costs, prices, and demand probabilities affects the final recommendation.

## 📂 Project Structure

```text
CampusBite-DSS/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── database/
│
├── src/
│   ├── data_generation/
│   ├── database/
│   ├── data_quality/
│   ├── sql_analysis/
│   ├── olap/
│   ├── decision_model/
│   ├── decision_analysis/
│   ├── decision_tree/
│   ├── performance/
│   ├── api/
│   └── ui/
│
├── tests/
├── docs/
├── outputs/
└── README.md
```

## 📈 Project Scope

The project is organized into five main phases:

1. Data Engineering & Database Design
2. Data Quality, SQL & OLAP Analytics
3. Decision Modeling & Sensitivity Analysis
4. Machine Learning & Performance Optimization
5. Full-Stack DSS Application

## 📌 Dataset

This project uses **synthetic data** generated specifically for academic purposes.

- Coverage: September 2024 – August 2025.
- Data generation: Fixed random seed (42).
- Database: SQLite.
- No real company or customer data is used.

## 👥 Team Members

Developed collaboratively by:

1. **Hazem Mohamed Saadawy Abdelhafiz**
2. **Mohamed Mahmoud Mohamed Abdelhakim**
3. **Mohamed Ahmed Ali Ahmed**
4. **Youssef Hussein Ali Ali**
5. **Abdelrahman Sherif Fathy Khalifa**
6. **Mostafa Ramadan Khalaf Sanousi**

## 🎯 Project Goal

To transform restaurant data into meaningful insights and practical recommendations, enabling smarter food preparation, reduced waste, and more efficient campus dining operations.

---

<div align="center">

**CampusBite DSS**

*Turning Data into Smarter Decisions.*

</div>
