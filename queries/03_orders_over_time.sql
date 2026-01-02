-- ============================================
-- Query 3: Orders Over Time
-- ============================================
-- Business Question:
-- How many orders were placed each month?
-- What is the overall trend from earliest to latest month?
-- ============================================

SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::DATE AS the_month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY the_month
ORDER BY the_month ASC;

-- ============================================
-- Key Concepts:
-- - DATE_TRUNC('month', ...) extracts year-month from timestamp
-- - ::DATE casts to cleaner date format (removes time component)
-- - Time series analysis for trend identification
--
-- Key Insight:
-- Orders grew steadily from late 2016 through mid-2018.
-- Sharp drops in Sept-Oct 2018 are data truncation artifacts
-- (dataset extraction date), not business decline.
-- Always check date boundaries before drawing conclusions.
-- ============================================
