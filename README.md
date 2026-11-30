# Banking / Credit Risk Analytics
## Exploratory Data Analysis & Business Insights

**Project tools:** Excel · SQL · Python · Power BI  
**Dataset:** 30,000 customer records · 25 columns

## Project Overview

This project explores historical credit-card customer data to understand observed payment defaults and their relationships with repayment status, credit limits, customer demographics, bill amounts, and payment amounts. It combines spreadsheet analysis, SQL queries, Python exploratory data analysis (EDA), and an interactive Power BI report.

**This is an exploratory analysis, not a predictive-modeling project.** The findings describe patterns in the supplied historical dataset and should not be interpreted as predictions of future default or as automatic lending decisions.

## Business Objectives

- Examine dataset structure, data quality, and descriptive statistics.
- Measure overall default prevalence and compare observed rates across customer groups.
- Explore repayment status, credit limits, bill amounts, and payment patterns.
- Communicate findings through visualizations and an interactive dashboard.
- Develop practical credit-risk monitoring recommendations while acknowledging analytical limitations.

## Dataset

The project uses a historical credit-card customer dataset containing **30,000 rows and 25 columns**. Fields include:

- Customer identifier (`ID`) and credit limit (`LIMIT_BAL`).
- Coded demographic variables and age.
- Repayment-status fields (`PAY_0` and `PAY_2`–`PAY_6`).
- Six bill-amount fields and six payment-amount fields.
- Target field indicating default payment next month (0/1).

Notebook checks recorded **zero missing values and zero duplicate rows**. Categorical values are retained as numeric codes; labels are not assumed where code definitions have not been verified.

## Tools and Workflow

| Tool | Work performed |
|---|---|
| Excel | Formulas, KPIs, PivotTables/PivotCharts, slicers, and dashboard work |
| SQL | Grouped summaries, `CASE`-based categories, risk segmentation, ranking, and repayment comparisons |
| Python | Data-quality checks, descriptive and visual analysis, outlier screening, and correlation using Pandas, NumPy, Matplotlib, and Seaborn |
| Power BI | Three-page interactive report: Credit Risk Overview; Customer Demographics & Credit Analysis; Repayment Behaviour & Risk Analysis |

The analysis includes descriptive, univariate, bivariate, and multivariate exploration, along with IQR-based outlier screening and correlation review.

## Key Results

| Metric | Result |
|---|---:|
| Total records | 30,000 |
| Defaulted customers | 6,636 |
| Non-defaulted customers | 23,364 |
| Observed default rate | 22.12% |
| Average credit limit | 167,484.32 |
| Median credit limit | 140,000 |
| Average age | 35.49 years |
| Median age | 34 years |

## Selected Findings

### Demographic comparisons

- Observed default rate was **24.17% for SEX code 1** and **20.78% for SEX code 2**.
- Education category 3 recorded **25.16%**, compared with **23.73%** for category 2.
- Marriage category 3 recorded approximately **26.01%**, compared with **23.47%** for category 1.
- These are descriptive comparisons across coded groups, not causal conclusions. The education chart includes all coded categories 0 through 6.

### Credit limit and age

- Customers who defaulted had an average credit limit of **130,109.66**; the corresponding figure for non-defaulted customers was **178,099.73**.
- Average age was similar: **35.73 years** for customers who defaulted and **35.42 years** for those who did not.
- The correlation between `LIMIT_BAL` and default status was approximately **−0.154**, indicating a modest negative association.

### Repayment behaviour

The report retains `PAY_0` codes −2 and −1 alongside codes 0 through 8. Notebook-recorded observed default rates were:

| PAY_0 code | Observed default rate |
|---:|---:|
| -2 | 13.23% |
| -1 | 16.78% |
| 0 | 12.81% |
| 1 | 33.95% |
| 2 | 69.14% |
| 3 | 75.78% |
| 4 | 68.42% |
| 5 | 50.00% |
| 6 | 54.55% |
| 7 | 77.78% |
| 8 | 57.89% |

Rates for smaller categories may be unstable and should be interpreted cautiously.

### Payments, bills, and outliers

- Average `PAY_AMT1` was **3,397.04** for defaulted customers and **6,307.34** for non-defaulted customers.
- IQR screening flagged **167 credit-limit outliers (0.56%)**, **2,745 `PAY_AMT1` outliers (9.15%)**, and **2,400 `BILL_AMT1` outliers (8.00%)**.
- These records were retained. Outlier flags are screening indicators, not proof of data errors.

## Power BI Report

The interactive Power BI report is organized into three pages:

1. **Credit Risk Overview**
2. **Customer Demographics & Credit Analysis**
3. **Repayment Behaviour & Risk Analysis**

The accompanying project report includes recreated charts based on notebook-stored summary values; these charts are not screenshots of the Power BI dashboard.

## Business Recommendations

- Monitor delayed or missed repayments and prioritize appropriate early follow-up.
- Review credit limits using repayment history and multiple financial indicators, rather than a single demographic field.
- Segment monitoring using combined repayment, credit-limit, bill, and payment behaviour.
- Track payment amounts over time and flag sustained low or declining payments.
- Reassess observed risk patterns periodically as new data becomes available.
- Use findings as decision-support signals, not automatic or definitive lending decisions.

## Limitations

- The historical sample may not represent all banking customers.
- Potentially relevant variables, such as income and employment stability, are not included.
- No predictive model was built or validated.
- Correlation does not establish causation.
- Outliers were retained and may affect summary statistics.
- Demographic fields are coded; interpretation depends on verified code definitions.
- Limited date information restricts detailed time-series analysis.

## Conclusion

Repayment behaviour and payment patterns are useful for understanding observed defaults in this dataset. Credit-limit differences were visible, while average age was broadly similar across default outcomes. The combined Excel, SQL, Python, and Power BI work demonstrates an end-to-end analytical workflow and provides a foundation for further monitoring analysis. Results are descriptive and should not be interpreted as predictions of future default.

## Suggested Repository Structure

```text
Credit-Risk-Analysis/
├── README.md
├── README.pdf
├── data/
│   └── (add the dataset here if it is permitted to share)
├── excel/
│   └── (Excel analysis and dashboard files)
├── sql/
│   └── (SQL scripts and queries)
├── python/
│   └── (Jupyter notebooks or Python scripts)
├── powerbi/
│   └── (Power BI report file)
├── presentation/
│   └── PPT_Credit_Risk_Analysis.pptx
└── report/
    └── Project_Report_Credit_Risk_Analysis.pdf
```

*Folder names above are a suggested organization. Adjust them to match the files actually included in your submission.*

## How to Use This Project

1. Review this README for the project scope, dataset, workflow, findings, and limitations.
2. Open the SQL scripts to review the grouped summaries, `CASE` logic, segmentation, and ranking queries.
3. Open the Python notebook or scripts to reproduce the data checks, EDA, charts, outlier screening, and correlation analysis.
4. Review the Excel workbook for KPI calculations, PivotTables/PivotCharts, slicers, and dashboard work.
5. Open the Power BI report and navigate through its three report pages.
6. Use the project report and presentation for a concise summary of the results and recommendations.

**Note:** The uploaded project report and presentation describe the analysis, but do not themselves include all underlying working files. Add the actual workbook, SQL scripts, notebook, dataset (if shareable), and Power BI file to the repository if they are part of the final submission.
