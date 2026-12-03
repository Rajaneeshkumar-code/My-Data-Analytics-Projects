# Excel Analytics Projects

This folder contains two Excel-based analytics projects that use customer and delivery-order data to explore business performance, identify patterns, and communicate findings through workbooks and dashboard-style reports.

## Projects at a glance

| Project | Business question | Main deliverables |
| --- | --- | --- |
| [Customer Churn Analysis](#1-customer-churn-analysis) | Which customer segments have higher churn, and which customer or service characteristics are associated with churn? | Excel workbooks, business-insights report, cleaned dataset |
| [Porter Delivery Analytics](#2-porter-delivery-analytics) | How do order protocols and operating conditions relate to delivery time, and where might delivery bottlenecks occur? | Excel workbook, delivery analytics dashboard, cleaned dataset |

---

## 1. Customer Churn Analysis

### Objective

Explore customer churn to understand how retention varies across customer groups and service characteristics. The analysis is intended to help identify segments for further investigation and inform retention planning; it does not claim that any one attribute causes churn.

### Key metrics and questions

- **Overall churn rate:** churned customers divided by the customer population in scope.
- **Churn by contract type:** compare churn rates across contract categories, while considering the size of each group.
- **Churn by tenure:** assess whether churn differs for newer and longer-tenured customers.
- **Charges and billing:** compare churn patterns across available charge and billing measures.
- **Service characteristics:** explore differences by internet plan and subscribed services, where present in the dataset.
- **Customer and account attributes:** examine available demographic, payment-method, and account dimensions.
- **Retention factors:** identify attributes that coincide with higher or lower churn for potential follow-up.

Comparisons should use consistent definitions and denominators. A segment's churn rate describes the share of that segment that churned; it is different from the segment's share of all churned customers.

### Project files

- [Basic customer churn workbook](Basic_Customer-churn-prediction-2020.xlsx)
- [Medium customer churn workbook](Medium_Customer-churn-prediction.xlsx)
- [Business insights report](Churn_Business%20Insights.pdf)
- [Cleaned customer churn dataset](Dataset/Customer_Churn_Prediction_cleaned_2020.csv)

---

## 2. Porter Delivery Analytics

### Objective

Analyze Porter order and delivery data to understand delivery-time performance, compare order protocols, and identify patterns that may point to operational delays or bottlenecks.

### Key metrics and questions

- **Delivery time:** summarize delivery duration and compare typical performance and variation across groups.
- **Order protocol versus delivery time:** compare delivery-time measures across the protocol categories available in the data.
- **Order and operating patterns:** explore delivery performance across available order, time, and operational dimensions.
- **Potential bottlenecks:** look for groups with longer or more variable delivery times that merit operational investigation.
- **Performance context:** consider demand and group sizes alongside delivery-time measures when interpreting comparisons.

The analysis is descriptive. Differences associated with a protocol or operating condition do not, on their own, establish that it caused a delivery delay.

### Project files

- [Porter analysis workbook](Porter.xlsx)
- [Delivery analytics dashboard](Porter_Order%20Delivery%20Analytics%20Dashboard.pdf)
- [Cleaned Porter dataset](Dataset/Porter_Cleaned_dataset.csv)

---

## Analysis workflow and tools

The projects follow a practical spreadsheet analytics workflow:

1. Review the source data and prepare a cleaned dataset.
2. Define measures and compare relevant customer or order segments.
3. Use Excel formulas, filters, and PivotTables to summarize data.
4. Present comparisons in workbook views and dashboard-style reports.
5. Translate observed patterns into business questions and follow-up opportunities.

**Tools and skills:** Microsoft Excel, data cleaning, PivotTables, formulas, exploratory analysis, KPI analysis, dashboarding, and business communication.

## Folder structure

```text
Excel_Project/
├── Basic_Customer-churn-prediction-2020.xlsx
├── Medium_Customer-churn-prediction.xlsx
├── Churn_Business Insights.pdf
├── Porter.xlsx
├── Porter_Order Delivery Analytics Dashboard.pdf
├── Readme.md
└── Dataset/
    ├── Customer_Churn_Prediction_cleaned_2020.csv
    └── Porter_Cleaned_dataset.csv
```

## How to explore

1. Open a workbook in Microsoft Excel or a compatible spreadsheet application.
2. Review the workbook's analysis sheets, summaries, and dashboard views.
3. Open the linked PDF reports for presentation-oriented summaries.
4. Inspect the cleaned CSV files for the data used in the analyses.

## Interpretation and data notes

- This README describes the focus and measures explored; consult the workbooks and reports for the actual charts and numerical results.
- Churn and delivery comparisons are descriptive and depend on the dataset, metric definitions, and analysis scope. They should not be interpreted as causal conclusions.
- Consider segment sizes and data quality when comparing rates or averages, and validate findings before making business decisions.
- Use the datasets in accordance with their applicable privacy, licensing, and usage requirements.
