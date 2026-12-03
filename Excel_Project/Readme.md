# Excel Analytics Projects

This folder contains two Excel-based data analytics projects: a customer churn analysis and a delivery operations analysis using Porter order data. Each project combines data preparation, spreadsheet analysis, and dashboard-style reporting to turn raw records into business-focused insights.

## Projects at a glance

| Project | Business question | Main deliverable |
| --- | --- | --- |
| [Customer Churn Analysis](#1-customer-churn-analysis) | Which customer groups are more likely to churn, and what customer or service characteristics are associated with churn? | Excel workbooks and a business-insights report |
| [Porter Delivery Analytics](#2-porter-delivery-analytics) | How do order protocols and operational conditions relate to delivery time, and where might delays arise? | Excel workbook and delivery analytics dashboard |

## 1. Customer Churn Analysis

### Objective
Analyze customer churn patterns to identify segments with comparatively high churn and explore the factors associated with customers leaving. The analysis is intended to support retention planning and further investigation—not to claim that any single factor causes churn.

### Metrics and analysis
The project examines churn measures and customer segments, including:

- **Overall churn rate:** churned customers as a share of the customer base in the analyzed data.
- **Churn by contract type:** compare churn rates across contract categories to understand how retention differs by commitment structure.
- **Customer tenure:** examine whether churn patterns vary with length of service.
- **Charges and service characteristics:** compare churn across relevant billing, internet, and subscribed-service attributes available in the dataset.
- **Customer profile and payment attributes:** review available demographic and payment-method dimensions for differences in churn.
- **Retention factors:** use segment comparisons to highlight characteristics associated with churn and potential areas for customer-retention follow-up.

Rates should be compared using the same denominator and time/data scope. Segment sizes should also be considered: a small group can show a high churn rate while contributing relatively few churned customers overall.

### Files
- [Basic customer churn workbook](Basic_Customer-churn-prediction-2020.xlsx)
- [Medium customer churn workbook](Medium_Customer-churn-prediction.xlsx)
- [Business insights report](Churn_Business%20Insights.pdf)
- [Cleaned customer churn dataset](Dataset/Customer_Churn_Prediction_cleaned_2020.csv)

## 2. Porter Delivery Analytics

### Objective
Explore delivery performance using Porter order data, with attention to the relationship between order protocols and delivery time. The analysis helps surface patterns that may indicate operational bottlenecks and where additional investigation could improve delivery reliability.

### Metrics and analysis
The project focuses on delivery-time performance and operational comparisons, including:

- **Delivery time:** summarize delivery duration and compare performance across relevant order groups.
- **Order protocol versus delivery time:** assess how protocol/order characteristics relate to observed delivery times.
- **Time and order patterns:** compare performance across available time, order, and operational dimensions in the data.
- **Bottleneck exploration:** look for groups or process conditions associated with longer delivery times, variability, or potential delays.
- **Operational interpretation:** use dashboard views to help prioritize follow-up questions about workflow, capacity, and order handling.

These are observational comparisons. A relationship between a protocol or order characteristic and delivery time does not, by itself, establish causation.

### Files
- [Porter analysis workbook](Porter.xlsx)
- [Delivery analytics dashboard](Porter_Order%20Delivery%20Analytics%20Dashboard.pdf)
- [Cleaned Porter dataset](Dataset/Porter_Cleaned_dataset.csv)

## Approach and tools

A typical workflow across the projects is:

1. Review the source data and prepare a cleaned dataset.
2. Use Excel features such as PivotTables, formulas, and filtering to summarize key measures and compare segments.
3. Build dashboard-style views and reports to communicate the analysis.
4. Translate patterns into business questions and practical areas for follow-up.

**Tools and skills:** Microsoft Excel, data cleaning, PivotTables, Power Query, formulas, exploratory analysis, KPI analysis, dashboarding, and business communication.

## Repository structure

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
2. Review the analysis sheets, summaries, and dashboard views.
3. Use the linked PDF reports for a presentation-oriented overview.
4. Refer to the cleaned CSV files when you want to inspect the data directly.

## Notes

- This README describes the focus and contents of the projects; it does not report specific numerical results. Consult the workbooks and reports for the values and visualizations.
- Findings depend on the available data, its definitions, and the analysis scope. Segment comparisons are descriptive and should be validated before making operational or retention decisions.
- Dataset contents may include sensitive or licensed information. Use the files in accordance with their applicable privacy and usage requirements.
