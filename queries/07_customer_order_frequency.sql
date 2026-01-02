-- ============================================
-- Query 7: Customer Order Frequency
-- ============================================
-- Business Question:
-- For customers who have placed more than one order,
-- what is the average number of days between their first and second order?
-- ============================================

WITH numbered_orders AS (
    SELECT 
        c.customer_unique_id,
        o.order_purchase_timestamp,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id 
            ORDER BY o.order_purchase_timestamp ASC
        ) AS row_num
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
),
order_timestamps AS (
    SELECT 
        customer_unique_id,
        MAX(CASE WHEN row_num = 1 THEN order_purchase_timestamp END) AS first_order,
        MAX(CASE WHEN row_num = 2 THEN order_purchase_timestamp END) AS second_order
    FROM numbered_orders
    WHERE row_num <= 2
    GROUP BY customer_unique_id
    HAVING MAX(CASE WHEN row_num = 2 THEN order_purchase_timestamp END) IS NOT NULL
)
SELECT
    AVG(second_order - first_order) AS avg_time_between_orders
FROM order_timestamps;

-- ============================================
-- Key Concepts:
-- - ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...) numbers rows within groups
-- - MAX(CASE WHEN ...) pivots rows to columns (conditional aggregation)
-- - HAVING filters groups after aggregation (vs WHERE before)
-- - customer_unique_id vs customer_id: always verify your keys
--
-- Key Insight:
-- Average time between 1st and 2nd order is 79 days.
-- This defines the retention window — marketing efforts should
-- target customers within this timeframe to encourage repeat purchases.
--
-- Data Discovery:
-- customer_id is unique per order (99,441 values).
-- customer_unique_id is the actual person (96,096 unique people).
-- ~3% of customers are repeat buyers.
-- ============================================
