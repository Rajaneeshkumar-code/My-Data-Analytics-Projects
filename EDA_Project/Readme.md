# Exploratory Data Analysis (EDA) Projects

This folder contains hands-on exploratory data analysis projects built with Python and Jupyter Notebook. The analyses use real-world datasets to investigate data quality, explore relationships between variables, identify patterns and trends, and communicate findings through statistical summaries and visualizations.

## Project Overview

The EDA projects in this folder follow a structured analytical workflow: loading raw data, understanding its structure, cleaning and transforming values, exploring distributions and relationships, and summarizing the insights discovered. Each project is available in both a reproducible Jupyter notebook and a PDF project report.

### Projects Included

| Project | Dataset | Notebook | Report | Analysis Focus |
|---|---|---|---|---|
| Google Play Store Analysis | `googleplaystore.csv` | [Gplaystore.ipynb](Python_Files/Gplaystore.ipynb) | [google_play_store_eda_report.pdf](Project_Reports/google_play_store_eda_report.pdf) | App categories, ratings, installs, reviews, size, pricing, and user engagement |
| Heart Disease Analysis | `heart.csv` | [Heart.ipynb](Python_Files/Heart.ipynb) | [heart_disease_eda_report.pdf](Project_Reports/heart_disease_eda_report.pdf) | Patient demographics and health indicators associated with heart disease |
| Hotel Booking Analysis | `hotel_bookings.csv` | [Hotel.ipynb](Python_Files/Hotel.ipynb) | [Hotel_Booking_EDA_Project_Report.pdf](Project_Reports/Hotel_Booking_EDA_Project_Report.pdf) | Cancellations, booking channels, customer types, seasons, and hotel types |

## Folder Structure

```text
EDA_Project/
├── Datasets/
│   ├── googleplaystore.csv
│   ├── heart.csv
│   └── hotel_bookings.csv
├── Project_Reports/
│   ├── google_play_store_eda_report.pdf
│   ├── heart_disease_eda_report.pdf
│   └── Hotel_Booking_EDA_Project_Report.pdf
├── Python_Files/
│   ├── Gplaystore.ipynb
│   ├── Heart.ipynb
│   └── Hotel.ipynb
└── README.md
```

## Skills Demonstrated

- **Data cleaning:** Handling missing values, duplicates, inconsistent formats, invalid entries, and incorrect data types.
- **Data wrangling:** Selecting columns, filtering records, transforming features, creating derived variables, grouping data, and preparing datasets for analysis.
- **Exploratory analysis:** Examining distributions, summary statistics, frequencies, outliers, correlations, and relationships between variables.
- **Statistical analysis:** Comparing groups, measuring descriptive statistics, identifying correlation patterns, and interpreting variability and central tendency.
- **Data visualization:** Building histograms, count plots, bar charts, box plots, scatter plots, line charts, heatmaps, and distribution plots.
- **Python libraries:** Using Pandas and NumPy for data manipulation and Matplotlib and Seaborn for visualization.
- **Data storytelling:** Turning analytical findings into clear conclusions and report-ready insights.

## Analysis Workflow

1. **Load and inspect:** Import each CSV dataset and examine its rows, columns, data types, and initial structure.
2. **Assess data quality:** Identify missing values, duplicate records, inconsistent labels, and outliers.
3. **Clean and transform:** Correct formats, handle null values, remove or retain invalid observations appropriately, and create useful features.
4. **Explore variables:** Calculate summary statistics and examine univariate distributions.
5. **Analyze relationships:** Compare variables using grouped statistics and bivariate or multivariate visualizations.
6. **Interpret findings:** Explain patterns, differences, and possible implications without overstating causality.
7. **Create reports:** Document the workflow and conclusions in notebooks and PDF reports.

## Key Findings

### Google Play Store

- The dataset is used to compare app categories and examine factors associated with app success and user engagement.
- Family and Game categories contain a large share of the applications.
- Most apps receive ratings in the positive range, with many concentrated between 4.0 and 4.5.
- Apps with more installs generally tend to have more reviews, suggesting stronger user engagement.
- Ratings, reviews, installs, size, type, and category can be explored together to understand differences across the app market.

### Heart Disease

- The analysis compares demographic and clinical variables across patients with and without heart disease.
- Heart disease appears to be associated with several health indicators, including blood pressure and cholesterol-related measurements.
- Age is an important factor when comparing patient risk groups.
- Visual comparisons help identify differences in distributions and relationships between clinical variables.

### Hotel Bookings

- Booking and cancellation behavior varies across hotel type, booking channel, customer type, and arrival period.
- City Hotels receive more bookings in this dataset than Resort Hotels.
- A substantial proportion of reservations are cancelled before check-in.
- Online travel agencies contribute significantly to the overall reservation volume.
- Seasonal patterns and lead-time differences can help explain variations in booking behavior.

> The findings above are descriptive insights from the available datasets and should not be interpreted as causal conclusions.

## Getting Started

### Prerequisites

- Python 3
- Jupyter Notebook or JupyterLab
- Git

### Install Dependencies

```bash
pip install jupyter pandas numpy matplotlib seaborn
```

### Clone the Repository

```bash
git clone https://github.com/Rajaneeshkumar-code/My-Data-Analytics-Projects.git
cd My-Data-Analytics-Projects
```

### Run the Notebooks

```bash
cd EDA_Project
jupyter notebook
```

Open a notebook from the `Python_Files` directory:

- `Gplaystore.ipynb`
- `Heart.ipynb`
- `Hotel.ipynb`

The datasets are located in `Datasets/`. PDF summaries of the completed analyses are available in `Project_Reports/`.

## Dataset Sources

- **Google Play Store:** [Kaggle — Google Play Store Apps](https://www.kaggle.com/datasets/lava18/google-play-store-apps)
- **Heart Disease:** [Kaggle — Heart Disease Dataset](https://www.kaggle.com/datasets/johnsmith88/heart-disease-dataset)
- **Hotel Bookings:** [Kaggle — Hotel Booking Demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

## Tools and Technologies

| Category | Tools |
|---|---|
| Language | Python |
| Environment | Jupyter Notebook |
| Data manipulation | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Data storage | CSV |
| Version control | Git, GitHub |

## Future Enhancements

- Combine similar cleaning and visualization operations into reusable Python functions.
- Add automated data-quality checks and validation tests.
- Introduce feature engineering for predictive or comparative analysis.
- Add interactive visualizations with Plotly or other dashboard tools.
- Build automated notebook reports for consistent project documentation.

## Author

**Rajaneesh Kumar**

- GitHub: [@Rajaneeshkumar-code](https://github.com/Rajaneeshkumar-code)
- LinkedIn: [Rajaneesh Kumar Ray](https://www.linkedin.com/in/rajaneeshkumarray/)
- Portfolio: [My Portfolio](https://rajaneeshkumar-code.github.io/My-_Portfolio/)
