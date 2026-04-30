# E-commerce SQL Sales Analysis

## 1. Objective

This project analyzes a synthetic e-commerce dataset to identify revenue drivers, channel performance, customer value, return risk, discount impact, and repeat purchase behavior.

The goal is to demonstrate SQL-based business analysis using multi-table joins, aggregations, CTEs, window functions, and marketing performance metrics.

## 2. Dataset Overview

This project uses a synthetic UK e-commerce dataset containing customers, products, orders, order items, returns, and marketing spend.

| Table | Rows | Description |
|---|---:|---|
| customers | 450 | Customer profile, segment, location, signup date |
| products | 25 | Product name, category, unit price, unit cost |
| orders | 1,400 | Order date, customer, channel, device, payment method, status |
| order_items | 3,489 | Product-level order lines with quantity, revenue, cost, and profit |
| returns | 101 | Returned order items, reasons, and refund amounts |
| marketing_spend | 84 | Monthly channel-level marketing spend, impressions, and clicks |

Only completed orders were included in revenue, profit, customer, and channel performance analysis.

## 3. Executive Summary

The dataset contains 1,344 completed orders from 430 customers, generating £597,481.81 in revenue and £277,706.31 in profit. The overall profit margin is 46.48%, with an average order value of £444.55.

Audio and Office were the two strongest revenue categories, while Accessories had the highest profit margin and lowest return rate. Direct, Referral, and Email were the most efficient channels by ROAS, while Meta Ads produced weak efficiency despite meaningful revenue. Small Business was the strongest customer segment by repeat purchase rate and revenue per customer.

The strongest business opportunity is to protect high-revenue categories, scale high-efficiency channels, reduce broad discounting, and build retention campaigns around high-value customer segments.

## 4. Key Findings

### Finding 1: Audio and Office are the strongest revenue categories

Audio generated the highest category revenue at £142,035.22, while Office followed almost exactly behind at £141,991.84. The difference between the two categories was only £43.38, meaning the business should treat both as core revenue drivers rather than relying on Audio alone.

| Category | Revenue | Profit | Profit Margin | Orders | Units Sold |
|---|---:|---:|---:|---:|---:|
| Audio | £142,035.22 | £67,490.22 | 47.52% | 570 | 1,660 |
| Office | £141,991.84 | £67,475.34 | 47.52% | 725 | 2,290 |
| Creator Gear | £113,289.71 | £50,101.71 | 44.22% | 463 | 1,373 |
| Wearables | £77,054.72 | £34,545.72 | 44.83% | 249 | 680 |
| Accessories | £65,851.74 | £34,307.74 | 52.10% | 591 | 1,803 |
| Storage | £57,258.58 | £23,785.58 | 41.54% | 252 | 657 |

Accessories generated lower total revenue, but had the highest profit margin at 52.10%. Storage was the weakest category by both revenue and margin.

### Finding 2: Channel revenue and channel efficiency tell different stories

Referral generated the highest revenue at £97,933.86, followed by Paid Search and Organic Search. However, revenue alone does not show whether a channel is efficient after marketing spend.

| Channel | Revenue | Profit | Profit Margin | Orders |
|---|---:|---:|---:|---:|
| Referral | £97,933.86 | £45,131.86 | 46.08% | 210 |
| Paid Search | £94,933.48 | £44,257.48 | 46.62% | 216 |
| Organic Search | £92,067.32 | £42,982.82 | 46.69% | 188 |
| Direct | £81,492.13 | £38,429.13 | 47.16% | 197 |
| Email | £79,623.29 | £37,291.29 | 46.83% | 191 |
| Meta Ads | £78,792.13 | £36,340.63 | 46.12% | 184 |
| TikTok Ads | £72,639.60 | £33,273.10 | 45.81% | 158 |

When marketing spend is included, Direct becomes the strongest channel by ROAS.

| Channel | Revenue | Spend | ROAS |
|---|---:|---:|---:|
| Direct | £81,492.13 | £4,074.52 | 20.00 |
| Referral | £97,933.86 | £11,533.05 | 8.49 |
| Email | £79,623.29 | £9,531.46 | 8.35 |
| Organic Search | £92,067.32 | £13,612.31 | 6.76 |
| TikTok Ads | £72,639.60 | £37,435.50 | 1.94 |
| Paid Search | £94,933.48 | £53,052.55 | 1.79 |
| Meta Ads | £78,792.13 | £68,637.37 | 1.15 |

Meta Ads had the weakest ROAS at 1.15, suggesting that paid social spend should be optimized before additional budget is allocated.

### Finding 3: October was the strongest month, followed by a sharp November decline

October generated the highest monthly revenue at £63,047.61, with the largest month-over-month growth rate at 23.66%. November then declined by 26.04%, the sharpest drop in the year.

| Month | Revenue | Profit | Orders | MoM Growth |
|---|---:|---:|---:|---:|
| 2025-06 | £42,872.37 | £19,921.37 | 100 | -11.46% |
| 2025-10 | £63,047.61 | £29,371.11 | 138 | 23.66% |
| 2025-11 | £46,631.17 | £21,607.17 | 100 | -26.04% |
| 2025-12 | £55,206.94 | £25,791.94 | 128 | 18.39% |

The October spike should be investigated further to determine whether it was driven by seasonality, promotional activity, product mix, or unusually strong channel performance.

### Finding 4: Creator is the largest segment, but Small Business is the highest-value segment

Creator generated the highest total revenue at £151,462.56. However, Small Business had the highest revenue per customer at £1,465.34 and the highest repeat customer rate at 90.48%.

| Segment | Revenue | Profit | Orders | Customers | Revenue per Customer |
|---|---:|---:|---:|---:|---:|
| Creator | £151,462.56 | £70,977.06 | 346 | 105 | £1,442.50 |
| Small Business | £123,088.44 | £57,445.44 | 274 | 84 | £1,465.34 |
| Family | £112,451.90 | £51,764.90 | 262 | 87 | £1,292.55 |
| Young Professional | £106,863.46 | £50,095.96 | 236 | 77 | £1,387.84 |
| Student | £103,615.45 | £47,422.95 | 226 | 77 | £1,345.66 |

Small Business should be treated as a high-value retention segment, while Creator should be treated as a scale segment.

### Finding 5: Accessories is the healthiest category by margin and return rate

Creator Gear had the highest return rate at 4.17%, followed by Audio at 3.99%. Audio also had the highest refund amount at £4,770.42.

| Category | Sold Items | Returned Items | Return Rate | Refund Amount |
|---|---:|---:|---:|---:|
| Creator Gear | 527 | 22 | 4.17% | £3,758.27 |
| Audio | 676 | 27 | 3.99% | £4,770.42 |
| Storage | 259 | 8 | 3.09% | £1,154.86 |
| Office | 917 | 26 | 2.84% | £3,502.38 |
| Wearables | 265 | 5 | 1.89% | £1,201.91 |
| Accessories | 704 | 13 | 1.85% | £1,146.49 |

Accessories combines the highest profit margin with the lowest return rate, making it the healthiest category in the dataset.

### Finding 6: Higher discounts reduced profitability

Profit margin declined consistently as discount rate increased. Orders with no discount had the highest profit margin at 51.48%, while orders with a 25% discount had the lowest margin at 35.64%.

| Discount Rate | Orders | Revenue | Avg Line Revenue | Profit | Profit Margin |
|---|---:|---:|---:|---:|---:|
| 0% | 863 | £246,603.55 | £198.08 | £126,952.05 | 51.48% |
| 5% | 364 | £72,950.61 | £178.80 | £36,143.11 | 49.54% |
| 10% | 374 | £74,951.21 | £177.61 | £34,671.21 | 46.26% |
| 15% | 369 | £71,156.89 | £171.88 | £30,600.89 | 43.00% |
| 20% | 365 | £69,785.63 | £160.80 | £27,228.63 | 39.02% |
| 25% | 383 | £62,033.92 | £145.96 | £22,110.42 | 35.64% |

Higher discounts did not appear to attract higher-value purchases. Broad discounting should be avoided unless it is targeted to specific products, customer segments, or retention campaigns.

### Finding 7: A few products drive category performance

Mini Projector was the highest-revenue product overall, generating £63,789.10. Action Camera ranked second with £49,004.88, followed by Noise Cancelling Headphones at £44,861.96.

Office performance depended heavily on Mini Projector, which contributed nearly 45% of Office category revenue. This product should be monitored closely for stock availability, pricing, and return behavior.

### Finding 8: Small Business has the strongest repeat purchase behavior

Small Business had the highest repeat customer rate at 90.48%, followed by Creator at 86.67%.

| Segment | Customers | Repeat Customers | Repeat Customer Rate | Avg Completed Orders | Avg Lifetime Revenue |
|---|---:|---:|---:|---:|---:|
| Small Business | 84 | 76 | 90.48% | 3.26 | £1,465.34 |
| Creator | 105 | 91 | 86.67% | 3.30 | £1,442.50 |
| Family | 87 | 75 | 86.21% | 3.01 | £1,292.55 |
| Student | 77 | 62 | 80.52% | 2.94 | £1,345.66 |
| Young Professional | 77 | 61 | 79.22% | 3.06 | £1,387.84 |

Small Business is the strongest retention segment because it combines the highest repeat rate with the highest average customer value.

## 5. Recommendations

1. Prioritize Audio and Office as core revenue categories, but monitor Audio return risk closely.

2. Use Accessories for margin-focused growth, bundles, and cross-sell campaigns because it has both the highest profit margin and the lowest return rate.

3. Optimize paid channels before increasing budget. Meta Ads, Paid Search, and TikTok Ads generated revenue but had weak ROAS compared with Direct, Referral, Email, and Organic Search.

4. Investigate the October revenue spike and November decline to understand whether the movement was caused by seasonality, campaigns, channel mix, or product mix.

5. Build retention and upsell campaigns for Small Business customers because they have the highest repeat purchase rate and the highest revenue per customer.

6. Avoid broad discounting. Higher discount levels reduced both profit margin and average line revenue.

7. Monitor leading products such as Mini Projector, Action Camera, and Noise Cancelling Headphones because category performance is concentrated around a small number of products.

## 6. Skills Demonstrated

- SQL joins across customers, products, orders, order items, returns, and marketing spend
- Aggregate analysis using `SUM`, `COUNT`, `AVG`, and profit margin calculations
- Business KPI calculation including revenue, profit, AOV, return rate, repeat rate, and ROAS
- CTE-based analysis
- Window functions for product ranking
- Customer segmentation and customer lifetime value analysis
- Marketing channel performance analysis
- Business insight writing and recommendation development

## 7. Limitations

This dataset is synthetic and should not be presented as real company data. The project demonstrates SQL analysis capability and business reasoning, but findings should be interpreted as practice insights rather than real market conclusions.

Future versions of this project could be improved by using a public real-world e-commerce dataset, adding cohort retention analysis, creating RFM segmentation, and building a Power BI dashboard from the SQL outputs.