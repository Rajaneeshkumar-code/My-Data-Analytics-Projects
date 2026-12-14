# Google Looker Studio Projects

This folder contains two dashboard projects built with Google Looker Studio: an HR workforce analysis and an online retail analysis. Each project brings together a source dataset, dashboard exports, and supporting reports to present data in a business-focused format.

## Projects

### HR Data Analysis

Explores workforce composition and employee outcomes to support people-related decisions, including understanding employee attrition and differences across departments and tenure.

**Live report:** https://datastudio.google.com/reporting/aeb983cd-5c82-40e5-91d5-51284f1dbefe

| Asset | Description |
|---|---|
| [`HR Analytics Final Dataset.xlsx`](./HR%20Data%20Analysis/HR%20Analytics%20Final%20Dataset.xlsx) | HR analysis dataset used as the report source. |
| [`HR_Dashboard.pdf`](./HR%20Data%20Analysis/HR_Dashboard.pdf) | Exported HR dashboard. |
| [`HR_Executive_Analytics_Report.pdf`](./HR%20Data%20Analysis/HR_Executive_Analytics_Report.pdf) | Executive-facing summary of the analysis. |

Areas covered include employee attrition, departmental headcount, average tenure, and performance ratings. The analysis is intended to help identify workforce patterns and inform employee engagement and retention discussions.

### Online Retail Analysis

Examines online retail data to summarize sales and business performance and make patterns in the retail dataset easier to explore through visual reporting.

**Live report:** https://datastudio.google.com/reporting/84ce5664-32c4-4514-bda8-5f2f763267c4

| Asset | Description |
|---|---|
| [`online_retail_II.xlsx`](./Online%20Retail%20Analysis/online_retail_II.xlsx) | Online Retail II dataset used for the analysis. |
| [`Online_Retail_Databoard.pdf`](./Online%20Retail%20Analysis/Online_Retail_Databoard.pdf) | Exported online retail dashboard. |
| [`Online_Retail_II_Dashboard_Performance_Report.pdf`](./Online%20Retail%20Analysis/Online_Retail_II_Dashboard_Performance_Report.pdf) | Supporting performance report for the dashboard. |

## Folder structure

```text
Google_Looker_Studio/
├── HR Data Analysis/
│   ├── HR Analytics Final Dataset.xlsx
│   ├── HR_Dashboard.pdf
│   └── HR_Executive_Analytics_Report.pdf
├── Online Retail Analysis/
│   ├── online_retail_II.xlsx
│   ├── Online_Retail_Databoard.pdf
│   └── Online_Retail_II_Dashboard_Performance_Report.pdf
└── README.md
```

## Viewing the project files

- Open the PDF files with any PDF reader to view the dashboard exports and supporting reports.
- Open the Excel workbooks with Microsoft Excel, LibreOffice Calc, or a compatible spreadsheet application to inspect the datasets.
- The PDFs are static exports; they do not provide the interactive filters or drill-down behavior of a live Looker Studio report.

To recreate or reconnect a report in Looker Studio, upload or place the relevant workbook in Google Drive, connect it as a data source, and configure the report charts and controls against the available fields. You may need to update field types, calculated fields, and date or currency settings when reconnecting the data source.

## Dataset availability

The datasets currently stored in this folder are included alongside their reports. Some large source datasets that exceed 100 MB are not included in this repository. If a data file referenced by a report is missing, obtain an authorized copy separately and connect it in Looker Studio; the PDF exports remain available for viewing the reported results.

## Tools

- Google Looker Studio for dashboards and visual reporting
- Microsoft Excel-compatible workbooks for data storage and preparation
- PDF exports for sharing and offline review
