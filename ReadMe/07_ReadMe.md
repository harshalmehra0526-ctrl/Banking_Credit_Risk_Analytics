# Banking / Credit Risk Analytics

## Project Overview
Exploratory analysis of historical credit-card customer data to understand observed default behaviour and patterns associated with repayment status, credit limits, demographics, bill amounts and payment amounts.

## Dataset
- 30,000 records
- 25 columns
- Target field: `default payment next month`
- Data fields include customer ID, credit limit, coded demographic attributes, age, repayment-status history, bill amounts and payment amounts.

## Tools
- Excel: calculations, KPI summary, PivotTables, PivotCharts, slicers, conditional formatting and additional formula sheet.
- SQL / MySQL: data setup and queries for aggregate analysis, demographic comparisons, repayment status, risk groupings and ranking.
- Python: Pandas, NumPy, Matplotlib and Seaborn for quality checks, descriptive statistics, distributions, comparisons, outlier screening and correlations.
- Power BI: report pages `Credit Risk Overview`, `Customer Demographics & Credit Analysis`, and `Repayment Behaviour & Risk Analysis`.

## Key Findings
- Defaulted customers: 6,636; non-defaulted: 23,364.
- Observed default rate: 22.12%.
- Average credit limit: 167,484.32; median: 140,000.
- Average age: 35.49 years; median age: 34.
- Observed default rate: SEX code 1 = 24.17%; SEX code 2 = 20.78%.
- Education code 3 = 25.16%; code 2 = 23.73%.
- PAY_0 code 3 = 75.78%; code 2 = 69.14%.
- Defaulted group mean LIMIT_BAL = 130,109.66 vs non-defaulted = 178,099.73.
- Mean PAY_AMT1: defaulted = 3,397.04 vs non-defaulted = 6,307.34.

## Recommendations
1. Monitor delayed or missed repayments for timely follow-up.
2. Review credit limits using repayment and financial behaviour, not one factor alone.
3. Combine repayment, bill, payment and credit-limit indicators for monitoring.
4. Track consistently low or declining payment amounts.
5. Revisit observed patterns as newer data becomes available.

## Limitations
This is descriptive EDA, not a validated predictive model. The data is historical and may not represent all credit customers. Correlation does not prove causation. Outliers were flagged using IQR and retained. Categorical codes should be interpreted only with the dataset's codebook. The dataset offers limited time detail for time-series analysis.

## Folder Contents (submission package)
- `01_Project_Report.pdf` — report
- `06_Presentation.pptx` — presentation slides
- `07_ReadMe.pdf` — printable project README
- `07_ReadMe.md` — editable README source
- `Credit_Risk_Analytics.sql` — SQL query file supplied
- `Credit_Risk_EDA.ipynb` — Python notebook supplied
- `Credit_Risk_Analysis.xlsx` — Excel workbook supplied
- `credit_risk_dashboard.pbix` — Power BI report supplied

## How to Review
Open the Excel workbook for formula/pivot/dashboard work; open the SQL file in MySQL Workbench and run queries against the imported `credit_risk_data` table; open the notebook in Jupyter/VS Code and run cells using the correct dataset path; open the PBIX file in Power BI Desktop to explore the three pages and slicers.

## Note on the deliverables
The PDF report and slide deck use findings recorded in the submitted notebook and SQL. Some report charts were recreated from stored summary results for clarity rather than copied as screenshots from Excel or Power BI. Please open the supplied workbook and PBIX in their native applications to confirm interactive visuals and slicers.
