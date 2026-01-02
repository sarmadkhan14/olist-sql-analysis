# Olist E-Commerce SQL Analysis

SQL analysis of Brazilian e-commerce data demonstrating window functions, CTEs, aggregations, and business analytics.

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

This dataset contains ~100k orders from 2016-2018 from multiple marketplaces in Brazil. It includes information on orders, products, customers, sellers, payments, and reviews.

### Schema Overview

| Table | Rows | Description |
|-------|------|-------------|
| customers | 99,441 | Customer information and location |
| orders | 99,441 | Order status and timestamps |
| order_items | 112,650 | Products within each order |
| order_payments | 103,886 | Payment methods and values |
| order_reviews | 99,224 | Customer reviews and scores |
| products | 32,951 | Product catalog |
| sellers | 3,095 | Seller information |
| geolocation | 1,000,163 | Zip code coordinates |
| product_category_name_translation | 71 | Category name translations |

## Queries

| # | Query | Key Concepts |
|---|-------|--------------|
| 01 | [Order Volume by Status](queries/01_order_volume_by_status.sql) | Window functions, percentage calculations |
| 02 | [Revenue by Payment Type](queries/02_revenue_by_payment_type.sql) | GROUP BY, multiple aggregates |
| 03 | [Orders Over Time](queries/03_orders_over_time.sql) | DATE_TRUNC, time series |
| 04 | [Top Categories by Revenue](queries/04_top_categories_by_revenue.sql) | Multi-table JOINs |
| 05 | [Average Delivery Time by State](queries/05_avg_delivery_time_by_state.sql) | AVG, NULL handling |
| 06 | [Seller Performance](queries/06_seller_performance.sql) | COUNT vs COUNT(DISTINCT) |
| 07 | [Customer Order Frequency](queries/07_customer_order_frequency.sql) | ROW_NUMBER, PARTITION BY, conditional aggregation |
| 08 | [Month-over-Month Growth](queries/08_month_over_month_growth.sql) | LAG window function |
| 09 | [Cumulative Revenue](queries/09_cumulative_revenue.sql) | Running totals with SUM OVER |
| 10 | [Comprehensive Category Analysis](queries/10_category_analysis.sql) | Everything combined |

## Key Findings

- **97%** of orders are delivered successfully
- **Credit card** dominates both transaction count and revenue
- **79 days** average between 1st and 2nd customer order
- **Top 5 categories = 52% of revenue** (health_beauty, watches_gifts, bed_bath_table, sports_leisure, computers_accessories)
- **São Paulo** has fastest delivery despite highest volume — infrastructure matters

## SQL Concepts Demonstrated

- Common Table Expressions (CTEs)
- Window Functions: `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`, `SUM OVER`, `PARTITION BY`
- Conditional Aggregation: `MAX(CASE WHEN...)`
- Date Functions: `DATE_TRUNC`, date arithmetic
- Filtering: `WHERE` vs `HAVING`
- Type Casting: `::DECIMAL`, `::DATE`
- Multi-table JOINs

## Setup

1. Create a PostgreSQL database
2. Run `schema/create_tables.sql` to create tables
3. Import CSV files from the Kaggle dataset
4. Execute queries from the `queries/` folder

## Author

Sarmad Khan Sherwani  
Associate Data Engineer  
[LinkedIn](https://linkedin.com/in/sarmad-sherwani)
