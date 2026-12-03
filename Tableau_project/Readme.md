# Google Play Store App Analysis

A Tableau project exploring the Google Play Store app landscape. The dataset was cleaned and prepared with Python, then analyzed and visualized in Tableau to surface patterns in app pricing, content ratings, categories, installations, and user ratings.

## Project Goals

- Understand the overall mix of free and paid apps.
- Examine content ratings and app categories across the store.
- Compare installation patterns by category.
- Summarize app ratings and identify insights that can inform product and marketing decisions.

## Key Findings

- **93% of apps are free**, indicating a highly competitive, predominantly free-to-download marketplace.
- **Everyone** is the most common content rating.
- **Family and Game** are the leading categories by installations.
- The **average app rating is 4.2**, suggesting generally positive ratings among the apps analyzed.

## Skills Used

- **Python:** data cleaning and preparation
- **Tableau:** data exploration, calculated analysis, dashboard design, and interactive visualizations
- **Analytics:** category, pricing, installation, content-rating, and rating analysis
- **Communication:** data storytelling and business reporting

## Business Recommendations

1. **Treat free-to-download as the default acquisition model.** With 93% of apps free, teams considering a paid download should clearly differentiate the product and validate willingness to pay. For free apps, evaluate sustainable monetization options such as subscriptions or in-app purchases where they fit the user experience.
2. **Explore Family and Game opportunities.** These categories lead installations, so businesses in these spaces can investigate successful user needs and engagement patterns. High installations also indicate competition; validate a distinct value proposition before investing.
3. **Design for a broad audience where appropriate.** The prevalence of the Everyone rating points to broad-audience apps being common. Consider accessibility, clear content descriptions, and age-appropriate design, while ensuring the app's actual content and audience determine its rating.
4. **Use 4.2 as context, not a guarantee.** Track rating trends, review feedback, and retention together. Prioritize recurring user pain points rather than optimizing for rating alone.
5. **Validate findings with current data.** Store listings and install counts change over time, so refresh the dataset and segment results by relevant factors before making investment decisions.

## Project Files

- [`GoogleplayStoreData_Basic.twbx`](GoogleplayStoreData_Basic.twbx) — packaged Tableau workbook
- [`GooglePlayStote_Medium&Advance.twb`](GooglePlayStote_Medium%26Advance.twb) — Tableau workbook
- [`GplayApp_Insights_Questions_in_Tableau.pdf`](GplayApp_Insights_Questions_in_Tableau.pdf) — project analysis questions
- [`Dataset/`](Dataset/) — project dataset folder

Open the `.twbx` packaged workbook in Tableau Desktop. The `.twb` workbook may require its referenced data source to be available.
