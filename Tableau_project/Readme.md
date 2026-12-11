# Tableau Projects

This folder contains two Tableau projects built from the source files in [`Dataset/`](Dataset/): a Google Play Store app analysis and an HR employee attrition analysis. Each project includes Tableau workbooks and a PDF summary or analysis guide. The workbooks provide interactive views, while the reports document the questions and findings.

## Project overview

| Project | Business questions | Tableau deliverables |
|---|---|---|
| [Google Play Store data analysis](Google%20Playstore%20data%20Analysis/) | How do app category, price, installs, ratings, reviews, and content ratings vary across the dataset? | Basic packaged workbook, medium/advanced workbook, and analysis-question PDF |
| [HR data analysis](HR%20Data%20Analysis/) | How does employee attrition vary across workforce characteristics, and what patterns appear in satisfaction, tenure, and performance? | HR workbook, packaged medium workbook, and business report PDF |

## Folder structure

```text
Tableau_project/
├── Dataset/
│   ├── googleplaystore_cleaned.csv
│   └── WA_Fn-UseC_-HR-Employee-Attrition.csv
├── Google Playstore data Analysis/
│   ├── GoogleplayStoreData_Basic.twbx
│   ├── GooglePlayStote_Medium&Advance.twb
│   └── GplayApp_Insights_Questions_in_Tableau.pdf
├── HR Data Analysis/
│   ├── HR_DATA.twb
│   ├── Medium HR Data.twbx
│   └── HR Analytics Business Report.pdf
└── Readme.md
```

## Datasets

### Google Play Store

[`Dataset/googleplaystore_cleaned.csv`](Dataset/googleplaystore_cleaned.csv) is the cleaned app-level dataset used for the Play Store project. It contains 10,357 rows and 13 columns, including app name, category, rating, review count, size, installs, free/paid type, price, content rating, genre, update date, and Android/version details. The source data is a snapshot: store listings and install counts can change, and some rows may not have a rating.

The repository's main README attributes the Google Play Store data to [Kaggle's Google Play Store Apps dataset](https://www.kaggle.com/datasets/lava18/google-play-store-apps).

### HR employee attrition

[`Dataset/WA_Fn-UseC_-HR-Employee-Attrition.csv`](Dataset/WA_Fn-UseC_-HR-Employee-Attrition.csv) contains 1,470 employee records and 35 fields. The fields describe attributes such as age, department, job role, business travel, distance from home, satisfaction ratings, income, overtime, performance rating, and years at the company. `Attrition` records whether an employee left in this dataset.

## Project objectives and key insights

### Google Play Store data analysis

**Objectives**

- Compare app availability and installs across categories and genres.
- Examine free versus paid apps, pricing, and content-rating mix.
- Explore the relationship between ratings, reviews, categories, and installs.
- Present the results in basic and medium/advanced Tableau views.

**Key insights from the included dataset and project summary**

- About 92.6% of the listed apps are marked free; the project summary rounds this to 93%.
- The average rating is about 4.20 among rows with a recorded rating.
- Family and Game are highlighted as leading categories by installs; Family and Game also have the largest app counts in this file.
- Everyone is the most common content rating.

These are descriptive results from the included snapshot, not current Google Play Store statistics. Install values in the source are reported in bands, so treat totals and category comparisons accordingly.

**Files**

- [`GoogleplayStoreData_Basic.twbx`](Google%20Playstore%20data%20Analysis/GoogleplayStoreData_Basic.twbx) — packaged Tableau workbook; open directly in Tableau.
- [`GooglePlayStote_Medium&Advance.twb`](Google%20Playstore%20data%20Analysis/GooglePlayStote_Medium%26Advance.twb) — Tableau workbook; reconnect it to the CSV if Tableau cannot locate its data source.
- [`GplayApp_Insights_Questions_in_Tableau.pdf`](Google%20Playstore%20data%20Analysis/GplayApp_Insights_Questions_in_Tableau.pdf) — analysis questions and project notes.

**Published dashboards:** [Google Play Store dashboard](https://public.tableau.com/views/Book2_17946453786880/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link) · [Medium/advanced dashboard](https://public.tableau.com/views/GooglePlayStote_Medium/AdvancedDashboard?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

### HR data analysis

**Objectives**

- Review overall attrition and compare employee counts across departments and job roles.
- Explore attrition alongside gender, age, distance from home, tenure, and monthly income.
- Examine workforce performance ratings and job satisfaction by role.
- Use the dashboard and report to guide further HR questions about retention; the dataset is descriptive and does not establish why an employee left.

**Key insights from the included dataset**

- 237 of the 1,470 employee records are marked as attrition, an overall rate of approximately 16.1% in this dataset.
- Attrition is recorded for 30.5% of employees whose `OverTime` value is Yes, compared with 10.4% where it is No.
- Department-level rates vary in this sample: Sales is approximately 20.6%, Human Resources 19.0%, and Research & Development 13.8%.

These are descriptive comparisons, not evidence that overtime or department causes attrition. They are sensitive to the dataset's population and should not be generalized to another organization without validation.

**Files**

- [`HR_DATA.twb`](HR%20Data%20Analysis/HR_DATA.twb) — Tableau workbook. If the source is missing, point its data connection to [`Dataset/WA_Fn-UseC_-HR-Employee-Attrition.csv`](Dataset/WA_Fn-UseC_-HR-Employee-Attrition.csv).
- [`Medium HR Data.twbx`](HR%20Data%20Analysis/Medium%20HR%20Data.twbx) — packaged Tableau workbook; open directly in Tableau.
- [`HR Analytics Business Report.pdf`](HR%20Data%20Analysis/HR%20Analytics%20Business%20Report.pdf) — HR analysis summary report.

**Published dashboards:** [Basic HR dashboard](https://public.tableau.com/views/HR_DATA_17968958579140/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link) · [Medium HR dashboard](https://public.tableau.com/views/MediumHRData/Dashboard2?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

## How to access and use the files

1. Clone or download the repository:

   ```bash
   git clone https://github.com/Rajaneeshkumar-code/My-Data-Analytics-Projects.git
   cd My-Data-Analytics-Projects/Tableau_project
   ```

2. Open a `.twbx` packaged workbook in Tableau Desktop or Tableau Public. A packaged workbook generally includes its data and is the easiest file to start with.
3. Open a `.twb` workbook in Tableau. If Tableau reports a missing connection, use **Data > [data source] > Edit Connection** (menu wording can vary by version) and select the matching CSV under `Dataset/`.
4. Use the PDF alongside the workbook for project questions and business context. You can also use the published Tableau links above in a browser.
5. To inspect or reuse the data outside Tableau, open the CSV files with a spreadsheet application or load them into another analysis tool. Preserve the source columns and document any additional cleaning or filters before comparing results.

The HR workbook may reference a machine-specific file location. Reconnecting it to the repository copy of the CSV makes the workbook usable on another computer. Packaged `.twbx` files are more portable, but their contents and behavior may vary by Tableau version.

## Tools

- Tableau Desktop / Tableau Public for opening and interacting with workbooks.
- CSV-compatible spreadsheet or data-analysis tools for inspecting source data.
- A PDF reader for the accompanying reports and analysis notes.