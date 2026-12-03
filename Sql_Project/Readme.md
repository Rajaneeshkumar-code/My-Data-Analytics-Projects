# BigQuery SQL Projects

A portfolio of SQL assignments and business-oriented analytics exercises built with **Google BigQuery Standard SQL**. The project progresses from foundational querying and data-quality checks to end-to-end analysis of HR, banking, e-commerce, and supply-chain scenarios.

> **What is included:** SQL scripts, assignment briefs and answer keys (where available), plus selected CSV query outputs. The SQL statements reference BigQuery datasets such as `hr_guided`, `bank_solo`, `shop_solo`, and `supply_stretch`; these datasets are not included here and must be available in your BigQuery environment to run the queries as written.

## Project contents

```text
Sql_Project/
├── ASSIGNMENTS/                       # Briefs, setup guide, and selected answer keys (PDF)
├── Query_Results_Assignment/          # Exported CSV outputs from selected exercises
│   ├── ASS3_Banking_Finance_results/
│   ├── ASS4_Solo_Project_Results/
│   └── ASS5_Stretch_Project_results/
├── ASS_SQL1.sql                       # HR guided assignment
├── ASS_SQL2.sql                       # Logistics guided exercise
├── ASS_SQL3.sql                       # Banking and finance solo assignment
├── ASS_Sql4.sql                       # E-commerce solo project
├── ASS_SQL5.sql                       # Supply-chain stretch project
└── Readme.md
```

## Assignments and case studies

### Learning materials and briefs

The [`ASSIGNMENTS/`](ASSIGNMENTS/) folder contains the BigQuery setup guide, guided assignment and project PDFs, solo assignment and project briefs, stretch project brief, and answer keys for selected solo and stretch work. See the [BigQuery setup guide](ASSIGNMENTS/00_BigQuery_Setup_Guide.pdf) before running the SQL.

### SQL scripts

| Script | Scenario | What the analysis covers |
|---|---|---|
| [`ASS_SQL1.sql`](ASS_SQL1.sql) | **HR guided assignment** | Defining a table schema; preparing an active-employee salary revision and estimating its department-level cost; filtering and aggregating employee records; salary bands and bonus calculations; joining employees to jobs and departments; finding missing performance reviews; manager/direct-report analysis; department salary comparisons; date and string functions; and creating and querying a department summary view. |
| [`ASS_SQL2.sql`](ASS_SQL2.sql) | **Logistics guided exercise** | Comparing row counts with distinct shipment counts to identify potential duplicate shipment records. |
| [`ASS_SQL3.sql`](ASS_SQL3.sql) | **Banking and finance case study** | KYC follow-up; transaction net flow by channel; account status summaries; customers without accounts; NULL-safe referral analysis; customer transaction and loan summaries; monthly spending categories and trends; late and missed loan payments; customer risk indicators; ranking large debits; inactive accounts; running balances and first negative balances; and validating branch deposit totals. |
| [`ASS_Sql4.sql`](ASS_Sql4.sql) | **E-commerce business case study** | Auditing and standardizing customer data; reconciling 2025 revenue to Finance; monthly revenue with month-over-month and year-over-year comparisons; product rankings; customer cohort retention; web conversion funnels; marketing acquisition cost and 90-day return; and RFM-based customer segments with an executive summary. |
| [`ASS_SQL5.sql`](ASS_SQL5.sql) | **Supply-chain stretch project** | Detecting consecutive stockout periods; calculating days of inventory cover and reorder alerts; building supplier on-time/in-full scorecards; recursively expanding a bill of materials and calculating material cost; and comparing query cost for partitioned and clustered inventory data. |

### Assignment briefs

The available briefs and reference materials are linked directly below:

- [00 — BigQuery Setup Guide](ASSIGNMENTS/00_BigQuery_Setup_Guide.pdf)
- [01 — SQL Guided Assignment](ASSIGNMENTS/01_SQL_Guided_Assignment.pdf)
- [02 — SQL Guided Project](ASSIGNMENTS/02_SQL_Guided_Project.pdf)
- [03 — SQL Solo Assignment](ASSIGNMENTS/03_SQL_Solo_Assignment.pdf) · [Answer key](ASSIGNMENTS/03a_SQL_Solo_Assignment_Answer_Key.pdf)
- [04 — SQL Solo Project](ASSIGNMENTS/04_SQL_Solo_Project.pdf) · [Answer key](ASSIGNMENTS/04a_SQL_Solo_Project_Answer_Key.pdf)
- [05 — SQL Stretch Project](ASSIGNMENTS/05_SQL_Stretch_Project.pdf) · [Answer key](ASSIGNMENTS/05a_SQL_Stretch_Project_Answer_Key.pdf)

## Query result files

CSV exports are available for the banking assignment, e-commerce solo project, and supply-chain stretch project under [`Query_Results_Assignment/`](Query_Results_Assignment/). They provide example outputs for selected queries and can be used to review results without running the SQL. The exports are organized by assignment; filenames identify the corresponding question or task.

## BigQuery SQL skills demonstrated

- **Query fundamentals:** `SELECT`, filtering with `WHERE`, sorting, limiting, `DISTINCT`, and conditional logic with `CASE`, `IF`, and `IFNULL`.
- **Aggregation and analysis:** `COUNT`, `COUNTIF`, `COUNT(DISTINCT ...)`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, and `HAVING`.
- **Joining and data modeling:** inner and outer joins, self-joins, multi-table analysis, handling unmatched records, and checking for duplicate keys or row multiplication.
- **CTEs and subqueries:** readable multi-step queries using `WITH`, reusable intermediate summaries, `EXISTS`/`NOT EXISTS`, and NULL-safe alternatives to `NOT IN`.
- **Window functions:** `ROW_NUMBER`, `RANK`-style ranking with `NTILE`, `LAG`, running totals, partitioned calculations, and gaps-and-islands streak analysis.
- **Date and text operations:** date filtering and arithmetic, `DATE_TRUNC`, `DATE_DIFF`, `DATE_ADD`, `EXTRACT`, `FORMAT_DATE`, `CONCAT`, `LOWER`, `TRIM`, `UPPER`, and `SPLIT`.
- **Analytical techniques:** revenue reconciliation, MoM/YoY trends, cohort retention, funnel conversion, CAC/ROAS, RFM segmentation, OTIF scorecards, inventory cover, and bill-of-materials cost rollups.
- **Data quality and reusable objects:** standardizing inconsistent values, identifying duplicate or unmatched records, creating tables and views, and documenting schema constraints.
- **BigQuery-specific features and performance:** backtick-quoted table references, `SAFE_DIVIDE`, `COUNTIF`, recursive CTEs, table partitioning and clustering, and considering bytes processed.

## Running the SQL

1. Open the [BigQuery Setup Guide](ASSIGNMENTS/00_BigQuery_Setup_Guide.pdf) and configure access to BigQuery.
2. Make sure the datasets and tables referenced by a script are available in your project. The scripts use example dataset names and may need their project or dataset identifiers adjusted for your environment.
3. Open the desired `.sql` file in the BigQuery SQL editor. Run individual statements or task sections, since some scripts contain multiple independent queries and table/view creation statements.
4. Review the matching CSV files in `Query_Results_Assignment/` when available. Query results can differ if your source data differs from the assignment data.

## Notes

- These are learning and portfolio exercises; query outputs depend on the underlying BigQuery data and permissions.
- Some assignments include PDFs and answer keys, while the `.sql` scripts contain the written query work and comments.
- The repository does not include credentials or the underlying BigQuery tables.

---

**Tools:** Google BigQuery · Standard SQL  
**Focus:** Data analysis · Business case studies · SQL practice
