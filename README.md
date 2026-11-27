# Olist E-Commerce SQL Analysis

## Overview
Analyzed the Brazilian Olist e-commerce dataset (~100K orders)
using SQL Server to uncover sales, customer, and product insights.

## Dataset
Olist Brazilian E-Commerce Public Dataset (Kaggle):
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Tools
SQL Server, SSMS

## SQL Skills Used
Multi-table JOINs, GROUP BY / HAVING, CTEs,
Window Functions (ROW_NUMBER, RANK, LAG), date analysis

## Key Findings

1. **Customers by state:** São Paulo (SP) has the most customers
   with 41,746, followed by RJ (12,852) and MG (11,635).

2. **Revenue by state:** SP also leads in revenue with ~5.2M,
   nearly 3x the second state (RJ, ~1.8M).

3. **Monthly trend:** Revenue grew steadily from late 2016 through 2017.

4. **Data quality note:** Some products have no category (NULL),
   so they appear as a separate group in category-level analysis.

## Screenshots
![Q1](q1_customers_by_state.png)
![Q6](q6_top_states_revenue.png)
![Q9](q9_top_products_per_category.png)
![Q10](q10_monthly_revenue.png)

## Files
- `olist_analysis.sql`: all queries with comments
