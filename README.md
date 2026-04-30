# E-commerce SQL Sales Analysis

## Overview

This project analyzes a synthetic UK e-commerce dataset using SQL Server. The goal is to identify revenue drivers, channel efficiency, customer value, return risk, discount impact, and repeat purchase behavior.

The project demonstrates practical SQL analysis skills for a marketing/data analyst portfolio.

## Business Questions

1. What are the overall revenue, cost, profit, profit margin, completed orders, customers, and average order value?
2. Which product categories generate the most revenue?
3. Which products drive performance within each category?
4. Which marketing channels generate the most revenue?
5. Which channels are most efficient after marketing spend is included?
6. How does revenue change month by month?
7. Which customer segments generate the most value?
8. Which categories have the highest return rate?
9. How do discount rates affect revenue and profitability?
10. Which customer segments show the strongest repeat purchase behavior?

## Dataset

This project uses a synthetic e-commerce dataset with six CSV tables:

| Table | Description |
|---|---|
| `customers.csv` | Customer profile, segment, location, and signup date |
| `products.csv` | Product name, category, unit price, and unit cost |
| `orders.csv` | Order date, customer, channel, device, payment method, and status |
| `order_items.csv` | Product-level order lines with revenue, cost, and profit |
| `returns.csv` | Returned items, return reasons, and refund amounts |
| `marketing_spend.csv` | Monthly marketing spend, impressions, and clicks by channel |

## Tools

- SQL Server
- SQL Server Management Studio
- Markdown

## SQL Skills Demonstrated

- Multi-table `JOIN`
- Aggregation with `SUM`, `COUNT`, `AVG`
- `GROUP BY` and `ORDER BY`
- `CASE WHEN`
- CTEs
- Window functions with `RANK()` and `LAG()`
- KPI calculation
- ROAS analysis
- Customer segmentation
- Return rate analysis
- Repeat purchase analysis

## Key Findings

- Total completed revenue was £597,481.81, with £277,706.31 in profit and a 46.48% profit margin.
- Audio and Office were the strongest revenue categories.
- Accessories had the highest profit margin and the lowest return rate, making it the healthiest category.
- Referral generated the most revenue, but Direct had the highest ROAS.
- Meta Ads had the weakest ROAS and should be optimized before further budget increases.
- October was the strongest revenue month, followed by a sharp decline in November.
- Creator was the largest revenue segment, while Small Business had the highest customer value and repeat purchase rate.
- Higher discounts reduced profit margin and did not increase average line revenue.

## Recommendations

1. Prioritize Audio and Office as core revenue categories, while monitoring Audio return risk.
2. Use Accessories for margin-focused promotions, bundles, and cross-sell campaigns.
3. Reallocate or optimize paid media spend, especially Meta Ads, Paid Search, and TikTok Ads.
4. Investigate the October revenue spike and November decline.
5. Build retention and upsell campaigns for Small Business customers.
6. Avoid broad discounting and use targeted discounts only when they improve total profit.

## Files

| File | Description |
|---|---|
| `sales_analysis_report.md` | Final written analysis report |
| `sales_analysis_queries.sql` | SQL queries used for the analysis |
| `data/` | Source CSV files |

## Limitations

This dataset is synthetic and should not be presented as real company data. The project is designed to demonstrate SQL analysis capability and business reasoning.

Future improvements could include:

- Using a public real-world e-commerce dataset
- Adding cohort retention analysis
- Adding RFM segmentation
- Creating SQL views for reusable analysis tables
- Building a Power BI dashboard from the SQL outputs

