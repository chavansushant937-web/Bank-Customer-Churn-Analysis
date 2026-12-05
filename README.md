# Bank Customer Churn Analysis

SQL and Excel project that finds which bank customers leave, why they leave, and which active customers should be contacted first.

## Project Overview

A bank wants to reduce customer churn. This project analyses **5,000 customers** to answer:

- How many customers churn, and where are they from?
- Which age, product, activity and complaint patterns drive churn?
- How much balance is lost, and which customers are at risk right now?

**Headline numbers**

| Total customers | Churned | Churn rate | Average balance |
|---|---|---|---|
| 5,000 | 1,315 | 26.3% | ₹8,55,857 |

## Tools Used

- **SQL**: 14 queries (GROUP BY, CASE WHEN, aggregations, window function RANK)
- **Microsoft Excel**: data preparation, pivot tables, slicers, dashboard

## Dataset

5,000 rows and 23 columns.

| Type | Columns |
|---|---|
| Customer | Customer_ID, Name, Gender, Age, City |
| Financial | Credit_Score, Balance, Estimated_Salary |
| Banking | Tenure_Years, Num_Products, Has_Credit_Card, Is_Active_Member |
| Behaviour | Complain, Churned |
| Derived bands | Age_Group, Tenure_Band, Credit_Band, Balance_Band, Activity_Status, Complaint_Status, Churn_Status, Product_Group, Risk_Flag |

## Workbook Structure

`Bank_customers_churn_analysis.xlsx`

| Sheet | Content |
|---|---|
| Data | Cleaned customer data with derived columns |
| Pivots | 11 pivot tables with slicers (city, age, tenure, credit, gender, products, activity, complaints, risk) |
| Query_Results | All 14 SQL queries with their outputs |
| Dashboard | KPI cards and charts |
| Key_Insights | Findings and recommendations |

## SQL Queries

All queries are in [`churn_queries.sql`](churn_queries.sql).

| # | Question | Key result |
|---|---|---|
| Q1 | Overall KPIs | 5,000 customers, 1,315 churned, 26.3% |
| Q2 | Churn by city | Delhi 31.54% (highest), Nagpur 22.18% (lowest) |
| Q3 | Churn by gender | Female 28.05%, Male 24.87% |
| Q4 | Churn by age group | 18.08% (18-29) rising to 40.6% (60+) |
| Q5 | Churn by number of products | 2 products 16.05%; 3 products 62.98%; 4 products 84.54% |
| Q6 | Active vs inactive | Active 16.38%, Inactive 37.04% |
| Q7 | Churned vs retained profile | Churned are older (41.4 vs 38.1) with higher balance |
| Q8 | Churn by tenure band | About 26% in every band |
| Q9 | Complaint vs churn | Complained 68.51%, No complaint 21.72% |
| Q10 | Balance lost by city | Mumbai ₹29.96 Cr, Pune ₹29.39 Cr, Delhi ₹24.31 Cr |
| Q11 | Credit score band vs churn | No clear pattern (22.68% to 27.59%) |
| Q12 | Top 10 at-risk customers | Inactive customers holding ₹25.5L to ₹32.9L |
| Q13 | City churn rank within gender | Delhi ranks #1 for both genders |
| Q14 | High-risk segment | 32 customers (inactive + complained + 3+ products), 100% churned |

Example (Q9):

```sql
SELECT CASE WHEN Complain=1 THEN 'Complained' ELSE 'No complaint' END AS complaint_status,
       COUNT(*) AS customers, ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY Complain;
```

## Key Insights

- Overall churn is 26.3% (1,315 of 5,000 customers).
- Customers with 3 or more products churn at 67.5%; customers with 2 products churn at only 16.1%.
- Inactive members churn at 37.0% vs 16.4% for active members.
- Customers who complained churn at 68.5% vs 21.7% for others.
- Delhi has the highest city churn (31.5%); Nagpur the lowest (22.2%).
- Tenure and credit score show little link to churn.

## Recommendations

1. Target inactive, high-balance customers with offers and check-ins.
2. Resolve complaints faster.
3. Review multi-product offers to understand why customers with 3 to 4 products leave.

## Files in This Repository

```
├── Bank_customers_churn_analysis.xlsx   # data, pivots, dashboard, insights
├── churn_queries.sql                    # all 14 SQL queries
├── Bank_Churn_Analysis.pptx             # project presentation
└── README.md
```

## How to Use

1. Open the Excel file to view the data, pivot tables and dashboard.
2. Load the `Data` sheet into any SQL database as a table named `customers`.
3. Run the queries from `churn_queries.sql`.

## Author

**Sushant Lahu Chavan**, BSc Computer Science, aspiring Data Analyst
