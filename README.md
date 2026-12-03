# 📊 My Data Analytics Projects

A portfolio of hands-on data analytics projects covering the full workflow: cleaning and exploring data, querying databases, and building interactive dashboards. Each folder focuses on a different tool in the modern analyst's toolkit.

![Python](https://img.shields.io/badge/Python-EDA-3776AB?logo=python&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Analysis-217346?logo=microsoftexcel&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboards-F2C811?logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Querying-4479A1?logo=postgresql&logoColor=white)
![Looker Studio](https://img.shields.io/badge/Looker%20Studio-Reports-4285F4?logo=looker&logoColor=white)
![Tableau](https://img.shields.io/badge/Tableau-Visualization-E97627?logo=tableau&logoColor=white)

---

## 📑 Table of Contents

- [About This Repository](#-about-this-repository)
- [Repository Structure](#-repository-structure)
- [Projects at a Glance](#-projects-at-a-glance)
- [Project Details](#-project-details)
- [Tools & Technologies](#-tools--technologies)
- [Skills Demonstrated](#-skills-demonstrated)
- [Getting Started](#-getting-started)
- [Typical Analysis Workflow](#-typical-analysis-workflow)
- [Contributing & Feedback](#-contributing--feedback)
- [About Me](#-about-me)
- [License](#-license)

---

## 📌 About This Repository

This repository documents my learning and practical work in data analytics. The goal of each project is to take a raw dataset, ask meaningful business questions, and turn the answers into clear insights and visuals that support decision-making.

I am working towards becoming a data analyst role so that I can solve practical problems using data.
<!-- TODO: Add 1-2 sentences about your background or what you're aiming for (e.g., "I'm building toward a Data Analyst role in ..."). -->

---

## 🗂️ Repository Structure

```
My-Data-Analytics-Projects/
│
├── EDA/                    # Exploratory Data Analysis (notebooks, cleaned data)
├── Excel/                  # Spreadsheet analysis, pivot tables, dashboards
├── Power BI/               # .pbix reports and dashboards
├── SQL/                    # Queries and database analysis
├── Google Looker Studio/   # Web-based interactive reports
├── Tableau/                # Workbooks and visualizations
│
└── README.md
```

<!-- TODO: Adjust folder names to match the exact names in your repo, and add sub-folders/files if you want to show them. -->

---

## 🔎 Projects at a Glance

<!-- TODO: Replace the placeholder rows with your real projects. Add or remove rows as needed. -->

| # | Project | Category | Tools | Key Focus |
|---|---------|----------|-------|-----------|
| 1 | Heart Disease Prediction, Hotel Booking Analysis, Google Play Store Analysis| EDA | Python, Pandas, Matplotlib, Seaborn | Data cleaning, patterns, outliers |
| 2 | Porter Analysis, Customer Churn Prediction | Excel | Excel, Pivot Tables, Charts | Summary analysis and dashboard |
| 3 | Google Play Store Analysis | Power BI | Power BI, DAX | KPI dashboard |
| 4 | Banking Finance, HR,Shop Solo ,Supply Stretch, logistic guided | SQL | SQL(Google BigQuery), Google Cloud Platform | Joins, aggregations, window functions |
| 5 | HR Data Analysis  | Looker Studio | Google Looker Studio | Shareable web report |
| 6 | Google Play Store Analysis | Tableau | Tableau | Interactive visual story |

## Projects
 
- [SQL Projects](./Sql_Project)
- [Power BI Projects](./PowerBI_project)
- [Tableau Projects](./Tableau_project)
- [Excel Projects](./Excel_Project)
- [Python EDA Projects](./EDA_Project)
- [Google Looker Studio Projects](./Google_looker_stdio_Project)

---

## 📁 Project Details

### 1️⃣ Exploratory Data Analysis (EDA)

**What's here:** Notebooks that investigate a dataset before any modeling or reporting: understanding its structure, fixing quality issues, and uncovering trends.

**Typical steps covered:**
- Inspecting shape, data types, and summary statistics
- Handling missing values and duplicates
- Detecting and treating outliers
- Univariate, bivariate, and multivariate analysis
- Correlation analysis and visual exploration

**Tools:** Python, Pandas, NumPy, Matplotlib, Seaborn, Jupyter Notebook

<!-- TODO: For each EDA project add: dataset name/source, the main questions asked, and 2-3 key findings. -->
## 📱 Google Play Store EDA
### Dataset: Google Play Store Dataset
### Source: https://www.kaggle.com/datasets/lava18/google-play-store-apps?select=googleplaystore.csv
Main Questions Asked
- What categories contain the highest number of apps?
- How do app ratings vary across categories?
- What is the relationship between app installs, reviews, and ratings?
  
Key Findings
- Family and Game categories contained the largest number of applications.
- Most apps received ratings between 4.0 and 4.5, indicating generally positive user feedback.
- Apps with higher install counts typically had more reviews, showing strong user engagement.
---
## ❤️ Heart Disease EDA

### Dataset: Heart Disease Dataset
### Source: https://www.kaggle.com/datasets/johnsmith88/heart-disease-dataset

Main Questions Asked
- Which factors are most associated with heart disease?
- How do age and gender influence heart disease prevalence?
- What is the relationship between cholesterol, blood pressure, and heart disease?
- Which patient characteristics indicate higher risk?
  
Key Findings
- Heart disease was more prevalent among older individuals.
- Certain health indicators, such as higher blood pressure and abnormal cholesterol levels, showed strong associations with heart disease.
- Male patients exhibited a higher occurrence of heart disease compared to female patients in the dataset.
## 🏨 Hotel Booking EDA

### Dataset: Hotel Booking Dataset
### Source: https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand

### Main Questions Asked
- What factors influence hotel booking cancellations?
- How do booking patterns vary across customer types and seasons?
- Which market segments generate the most bookings?
- What are the differences between City Hotels and Resort Hotels?

Key Findings
- A significant portion of bookings were cancelled before check-in.
- City Hotels received more bookings than Resort Hotels.
- Online travel agencies contributed a large share of total reservations.

### 2️⃣ Excel

**What's here:** Analysis built entirely in Microsoft Excel, from cleaning raw data to presenting results in a dashboard.

**Typical techniques covered:**
- Data cleaning (Text functions, Remove Duplicates, Power Query)
- Formulas and lookups (`VLOOKUP` / `XLOOKUP`, `INDEX-MATCH`, `SUMIFS`, `COUNTIFS`, `IF`)
- Pivot Tables and Pivot Charts
- Conditional formatting
- Slicers and interactive dashboards

**Tools:** Microsoft Excel

### 🏃‍♂️ Workbook : Basic_Customer-churn-prediction-2020.xlsx & Medium_Customer-churn-prediction-2020.xlsx

- Business Problem : Reduce telecom customer churn and revenue loss

- key insights: International plans, high charges, and customer service complaints drive churn; voicemail plans improve retention; Area 415 shows highest churn; estimated churn revenue loss = 54,741.53.

### 🚚 Workbook: Porter.xlsx

- Business Problem: Improve delivery operations and customer experience

- key insights: Market 2 drives highest demand; weekends are peak periods; Italian stores have longest delivery times; only 13.14% orders delivered within 30 minutes; Protocol 7 is most efficient.

<!-- TODO: List each workbook, what business problem it addresses, and key insights. -->

---

### 3️⃣ Power BI

**What's here:** Interactive reports and dashboards (`.pbix` files) built from cleaned and modeled data.

**Typical techniques covered:**
- Data import and transformation with Power Query
- Data modeling (relationships, star schema)
- DAX measures and calculated columns
- KPI cards, slicers, drill-through, and tooltips
- Dashboard layout and storytelling

**Tools:** Power BI Desktop, DAX, Power Query

<!-- TODO: Add dashboard screenshots, e.g. ![Dashboard](Power%20BI/images/dashboard.png) -->
## Basic Dashboard
![Basic Dashboard](PowerBI_project/Screenshot_Dashboard/PowerBI_DashBoard.png)
## Medium Dashboard
![Medium Dashboard](PowerBI_project/Screenshot_Dashboard/MediumPowerBIDashboard.png)
## Advanced Dashboard
![Advanced Dashboard](PowerBI_project/Screenshot_Dashboard/Advanced_Dashboard.png)

---

### 4️⃣ SQL

**What's here:** SQL scripts that answer business questions directly from relational databases.

**Typical techniques covered:**
- `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`
- Joins (`INNER`, `LEFT`, `RIGHT`, `FULL`)
- Subqueries and CTEs
- Window functions (`ROW_NUMBER`, `RANK`, `LAG`, `LEAD`)
- Data cleaning and transformation in SQL

**Tools:** SQL (Google BigQuery), Google Cloud Platform (GCP))

<!-- TODO: Summarize the database/schema used and a few example questions your queries answer. -->
## 📊 HR Database Overview
- This project uses a Human Resources (HR) database built in Google BigQuery. The schema contains employee-related data, including employee details, departments, job - roles, leave records, and performance reviews. The assignments and projects focus on practicing SQL fundamentals and analytical querying techniques using realistic - business scenarios.
### Example Questions Answered
- Which employees belong to a specific department?
- How many employees work in each department?
- Which employees have taken leave during a given period?
- What is the average performance rating by department?
- Which employees have job titles matching a specific pattern?
- How can employee, department, and job information be combined using joins?
- Which departments meet certain aggregate performance or employee-count criteria?
- How can views and subqueries be used to simplify HR reporting and analysis?
  
---

### 5️⃣ Google Looker Studio

**What's here:** Web-based dashboards connected to data sources such as Google Sheets or CSV files, designed for easy sharing.

**Typical techniques covered:**
- Connecting and blending data sources
- Calculated fields
- Filters, date-range controls, and interactive charts
- Designing clean, shareable reports

**Tools:** Google Looker Studio, Google Sheets

**Live report:** https://datastudio.google.com/reporting/aeb983cd-5c82-40e5-91d5-51284f1dbefe <!-- TODO: Paste public report link(s) here -->

---

### 6️⃣ Tableau

**What's here:** Visual analytics workbooks featuring interactive charts and dashboards.

**Typical techniques covered:**
- Connecting to and preparing data
- Calculated fields and parameters
- Dimensions vs. measures, hierarchies, and groups
- Charts: bar, line, map, scatter, treemap, and more
- Dashboard actions and storytelling

**Tools:** Tableau Public / Tableau Desktop

**Live dashboard:** https://public.tableau.com/app/profile/rajaneesh.kumar3792/vizzes  <!-- TODO: Paste Tableau Public link(s) here -->

---

## 🛠️ Tools & Technologies

| Category | Tools |
|----------|-------|
| **Programming** | Python (Pandas, NumPy, Matplotlib, Seaborn) |
| **Spreadsheets** | Microsoft Excel |
| **Databases** | SQL |
| **BI & Visualization** | Power BI, Tableau, Google Looker Studio |
| **Environment** | Jupyter Notebook, Git & GitHub |

---

## 🎯 Skills Demonstrated

- **Data cleaning & preparation**: handling nulls, duplicates, inconsistent formats
- **Exploratory analysis**: summary statistics, trends, correlations, outliers
- **Querying & modeling**: SQL, relational thinking, DAX measures
- **Data visualization**: choosing the right chart and designing readable dashboards
- **Dashboard development**: KPIs, filters, interactivity across three BI platforms
- **Data storytelling**: turning numbers into actionable business insights

---

## 🚀 Getting Started

### Clone the repository

```bash
git clone https://github.com/Rajaneeshkumar-code/My-Data-Analytics-Projects.git
cd My-Data-Analytics-Projects
```

### Open the projects

| Folder | What you need |
|--------|---------------|
| `EDA/` | Python 3.x and Jupyter (`pip install jupyter pandas numpy matplotlib seaborn`), then run `jupyter notebook` |
| `Excel/` | Microsoft Excel (or a compatible spreadsheet app) |
| `Power BI/` | [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (Windows) to open `.pbix` files |
| `SQL/` | Any SQL client or database matching the dialect used |
| `Google Looker Studio/` | A web browser: open the shared report links |
| `Tableau/` | [Tableau Public](https://public.tableau.com/) (free) or Tableau Desktop |

> 💡 Each project folder may include its own dataset, scripts, and notes. Check inside the folder for details.

---

## 🔄 Typical Analysis Workflow

```
1. Define the question  →  2. Collect data  →  3. Clean & prepare
        ↓
4. Explore & analyze    →  5. Visualize     →  6. Share insights
```

---

## 🤝 Contributing & Feedback

This is a personal learning portfolio, but suggestions are welcome. If you spot an issue or have an idea for improving an analysis or dashboard:

1. Open an **Issue** describing the suggestion, or
2. Fork the repo, make your changes on a branch, and open a **Pull Request**.

---

## 👤 About Me

**Rajaneesh Kumar**

- GitHub: [@Rajaneeshkumar-code](https://github.com/Rajaneeshkumar-code)
- LinkedIn:https://www.linkedin.com/in/rajaneeshkumarray/ <!-- TODO: add link -->
- Email: rajaneeshkumarbgp@gmail.com<!-- TODO: add email -->
- Portfolio / Tableau Public:https://rajaneeshkumar-code.github.io/My-_Portfolio/ <!-- TODO: add link -->

---

## 📄 License

<!-- TODO: Choose a license (e.g., MIT) and add a LICENSE file, or remove this section. -->
This project is available under the [MIT License](LICENSE).

---

⭐ If you found something useful here, consider giving the repo a star!
