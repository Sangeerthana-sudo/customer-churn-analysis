# Customer Churn Analysis

End-to-end telecom customer churn analysis using **Python, MySQL and Power BI**.

> **Data notice:** This project uses 3,000 synthetic customer records created for learning. It does not represent a real company or real customers.

## Business problem
A fictional telecom company wants to understand customer churn, identify segments with higher churn rates and create a shortlist of existing customers for retention follow-up.

## Business questions
1. What is the overall churn rate?
2. Which contract types have the highest churn rate?
3. How does churn vary by tenure group?
4. Which payment methods and internet service groups show higher churn?
5. How do support tickets and late payments vary among customers?
6. Which active customers meet the rule-based at-risk criteria?

## Tools
- Python: pandas, NumPy, Matplotlib, seaborn
- MySQL 8: database and SQL analysis
- Power BI Desktop: DAX and interactive dashboard
- Google Colab or Jupyter Notebook

## Dataset
`Dataset/customer_churn_raw.csv` contains 3,000 rows and 15 original columns.

| Column | Description |
|---|---|
| CustomerID | Unique customer ID |
| Gender | Customer gender category |
| SeniorCitizen | Senior citizen indicator (0/1) |
| Partner | Partner indicator |
| Dependents | Dependents indicator |
| TenureMonths | Months with the company |
| PhoneService | Phone service indicator |
| InternetService | Internet service category |
| Contract | Contract type |
| PaymentMethod | Payment method |
| PaperlessBilling | Paperless billing indicator |
| MonthlyCharges | Monthly charge |
| TotalCharges | Accumulated charges |
| SupportTicketsLast90Days | Recent support tickets |
| LatePaymentsLast90Days | Recent late payments |
| Churn | Whether the customer left (Yes/No) |

## Repository structure
```text
customer-churn-analysis/
├── Dataset/
│   ├── customer_churn_raw.csv
│   ├── customer_churn_clean.csv
│   └── at_risk_customers.csv
├── Python/
│   └── Customer_Churn_Analysis.ipynb
├── SQL/
│   └── customer_churn_analysis.sql
├── PowerBI/
│   ├── Customer_Churn_Analysis.pbix
│   └── measures.dax
├── Screenshots/
│   ├── executive-overview.png
│   ├── churn-drivers.png
│   └── at-risk-customers.png
├── README.md
├── requirements.txt
└── .gitignore
```

## Workflow

### 1. Python — data cleaning and EDA
1. Load the raw CSV with pandas.
2. Inspect `head()`, `shape`, `info()` and `describe()`.
3. Check missing values, duplicate rows and duplicate CustomerID values.
4. Standardise text columns and validate non-negative tenure and charges.
5. Create `ChurnFlag` where Yes = 1 and No = 0.
6. Create tenure and charge bands.
7. Export `customer_churn_clean.csv`.
8. Analyse churn by contract, tenure, payment method and internet service.
9. Create charts and export `at_risk_customers.csv`.

Example:
```python
import pandas as pd
df = pd.read_csv("Dataset/customer_churn_raw.csv")
print(df.shape)
print(df.info())
print(df.isna().sum())
print("Duplicate IDs:", df["CustomerID"].duplicated().sum())
df = df.drop_duplicates(subset=["CustomerID"])
df["ChurnFlag"] = df["Churn"].map({"Yes": 1, "No": 0})
df.to_csv("Dataset/customer_churn_clean.csv", index=False)
```

### 2. MySQL — SQL analysis
1. Create database `churn_analysis`.
2. Create the `customers` table using `SQL/customer_churn_analysis.sql`.
3. Import `customer_churn_clean.csv` with MySQL Workbench → Table Data Import Wizard.
4. Run the SQL queries.
5. Reconcile customer totals and churn rate with Python.

Analysis includes total/churned/active customers, churn rate by contract, payment method and tenure, average monthly charges by churn status, and the at-risk watchlist.

### 3. Power BI — dashboard
1. Get Data → Text/CSV → select `customer_churn_clean.csv`.
2. Check data types in Power Query.
3. Rename the table `Customers`.
4. Create measures from `PowerBI/measures.dax`.
5. Build the report pages below.
6. Add slicers and test interactions.
7. Save as `Customer_Churn_Analysis.pbix`.

## Dashboard pages
**Page 1 — Executive Overview**
- KPI cards: Total Customers, Churned Customers, Active Customers, Churn Rate
- Average Monthly Charges
- Churn rate by contract and tenure
- Churn by payment method
- Slicers: Contract, Internet Service, Payment Method, Tenure Band

**Page 2 — Churn Drivers**
- Churn rate by contract
- Churn rate by payment method
- Churn rate by internet service
- Churn rate by tenure band
- Matrix: Contract × Internet Service with customer count and churn rate

**Page 3 — At-Risk Customers**
- Customer ID, tenure, contract, monthly charges, support tickets and late payments
- Use `at_risk_customers.csv` for the customer shortlist

## At-risk rule
An active customer is included if at least one condition is true:
- Month-to-month contract
- Tenure is 12 months or less
- At least 3 support tickets in the last 90 days
- At least 2 late payments in the last 90 days

This is a transparent **rule-based watchlist**, not a machine-learning prediction model.

## Findings — complete after running the project
- Overall churn rate: `[insert calculated result]`
- Segment with highest churn rate: `[insert segment and rate]`
- Tenure group with highest churn rate: `[insert group and rate]`
- Payment method with highest churn rate: `[insert method and rate]`
- Active customers on watchlist: `[insert count]`

## Recommendations to evaluate
- Test annual-contract incentives for month-to-month customers.
- Proactively contact customers with repeated support tickets.
- Investigate billing friction among customers with late payments.
- Monitor the first-year customer experience.

Do not claim that these actions reduced churn; this project does not run a retention experiment.

## Validation checklist
- [ ] Raw data retained unchanged
- [ ] CustomerID uniqueness checked
- [ ] Missing and invalid values reviewed
- [ ] Python and SQL customer totals reconcile
- [ ] Python and Power BI churn rates reconcile
- [ ] At-risk list contains only `Churn = No`
- [ ] Dashboard screenshots added
- [ ] Findings completed using actual outputs

## Limitations
Synthetic data; snapshot rather than customer history; rule-based watchlist rather than predictive model; segment differences do not prove causation.

## Skills demonstrated
Python, pandas, NumPy, EDA, data cleaning, MySQL, SQL aggregations, CASE statements, customer segmentation, DAX, Power BI, KPI reporting, dashboard design and business communication.
