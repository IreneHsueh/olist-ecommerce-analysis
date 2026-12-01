# Olist E-Commerce Sales & Delivery Performance Analysis

## Project Overview
- This project uses SQL and Tableau to analyze the Olist Brazilian E-Commerce Public Dataset, focusing on sales trends, product category performance, regional delivery times, and customer review scores.

**Tools Used:** SQLite, SQL, Letos, Tableau Public, Git, and GitHub

**Dataset:** [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Questions

This project addresses four key business questions:
1. How has monthly revenue changed over time?
2. Which product categories generate the highest revenue?
3. Which regions have longer average delivery times?
4. What is the relationship between late deliveries and customer review scores?

## Key Findings

### 1. Sales Performance
- Delivered orders generated approximately **R$13.22 million** in product revenue.
- Monthly revenue and order volume generally increased during the main observation period.
- Average Order Value (AOV) remained relatively stable during much of the period, suggesting that increased order volume was an important contributor to revenue growth.

### 2. Product Category Performance
- The highest-revenue product categories were:
| Product Category | Revenue (BRL) |
|---|---:|
| Health & Beauty | R$1,233,131.72 |
| Watches & Gifts | R$1,166,176.98 |
| Bed, Bath & Table | R$1,023,434.76 |
| Sports & Leisure | R$954,852.55 |
| Computers & Accessories | R$887,724.61 |

-> Health & Beauty generated the highest product revenue, followed by Watches & Gifts and Bed, Bath & Table.

### 3. Regional Delivery Performance
- Average delivery times varied across Brazilian states.
- The states with the longest average delivery times included:
| State | Average Delivery Days | Orders |
|---|---:|---:|
| RR | 29.34 | 41 |
| AP | 27.18 | 67 |
| AM | 26.36 | 145 |

-> Roraima (RR) had the longest average delivery time at 29.34 days. However, its relatively small order volume should be considered when interpreting this result.

### 4. Delivery Delays and Customer Satisfaction
- **On-time deliveries:** Average review score of 4.29/5
- **Late deliveries:** Average review score of 2.27/5
- **Difference:** 2.02 points

-> Late deliveries were associated with substantially lower customer review scores. However, this analysis identifies an association rather than establishing causation.

## SQL Analysis & Methodology
The analysis applied the following SQL techniques:
- **Joins:** `INNER JOIN` and `LEFT JOIN` to combine related datasets.
- **Aggregations:** `GROUP BY`, `SUM()`, `AVG()`, and `COUNT(DISTINCT)` to calculate business metrics.
- **Conditional Logic:** `CASE WHEN` to classify deliveries as late or on time.
- **Subqueries:** To manage data granularity and handle multiple reviews associated with the same order.
- **Data Cleaning:** `SUBSTR()`, `INSTR()`, `CAST()`, and `PRINTF()` to standardize imported date formats.
- **Views:** `CREATE VIEW` to reuse cleaned order dates across analyses.
- **Sorting and Filtering:** `ORDER BY` and conditional filters to identify categories and regions of interest.

### Metric Definitions and Assumptions
- **Revenue:** Sum of product prices for delivered orders, excluding freight charges.
- **Average Order Value (AOV):** Total product revenue divided by the number of distinct orders.
- **Delivery Time:** Calendar-day difference between purchase date and actual delivery date.
- **Late Delivery:** An order delivered after its estimated delivery date.
- **Review Score:** Multiple reviews associated with the same order are averaged into one order-level score.
- **Data Limitations:** Months with very few observations may show unusually high or low metrics and should be interpreted cautiously.

## Tableau Dashboard
The interactive Tableau dashboard includes six visualizations:
1. Monthly Revenue Trend
2. Monthly Orders Trend
3. Average Order Value Trend
4. Top 10 Product Categories by Revenue
5. Top 10 States with the Longest Average Delivery Time
6. Average Review Score by Delivery Status

**[View the Interactive Tableau Dashboard](https://public.tableau.com:9443/views/OlistE-CommercePerformanceDashboard_17960867764160/OlistE?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

## Project Structure

```text
olist-ecommerce-analysis/
├── Data/
│   ├── RAW/
│   └── processed/
│       ├── monthly_revenue.csv
│       ├── monthly_sales_kpis.csv
│       ├── category_performance.csv
│       ├── delivery_performance.csv
│       └── delivery_reviews.csv
├── sql/
│   ├── 00_clean_orders.sql
│   ├── 01_monthly_revenue.sql
│   ├── 02_sales_kpis.sql
│   ├── 03_category_performance.sql
│   ├── 04_delivery_performance.sql
│   └── 05_delivery_reviews.sql
├── tableau/
│   └── Olist E-Commerce Performance Dashboard.twbx
└── README.md
```

The `sql/` folder contains data cleaning and analysis queries, `Data/processed/` contains the aggregated datasets used for visualization, and `tableau/` contains the packaged Tableau workbook.

Raw data files and local SQLite databases are excluded from version control.
