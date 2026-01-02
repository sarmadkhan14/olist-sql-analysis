-- ============================================
-- Query 8: Month-over-Month Order Growth
-- ============================================
-- Business Question:
-- What is the percentage change in number of orders
-- compared to the previous month?
-- ============================================

WITH monthly_orders AS (
    SELECT
        DATE_TRUNC('month', order_purchase_timestamp)::DATE AS the_month,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY the_month
    ORDER BY the_month ASC
)
SELECT
    the_month,
    total_orders,
    LAG(total_orders, 1) OVER (ORDER BY the_month) AS prev_month_orders,
    ROUND(
        (total_orders - LAG(total_orders, 1) OVER (ORDER BY the_month))::DECIMAL 
        / LAG(total_orders, 1) OVER (ORDER BY the_month) * 100
    , 2) AS pct_change
FROM monthly_orders;

-- ============================================
-- Key Concepts:
-- - LAG(column, n) OVER (ORDER BY ...) accesses previous row's value
-- - First row returns NULL (no previous row exists)
-- - Percentage change formula: (current - previous) / previous * 100
--
-- Key Insight:
-- Extreme values at dataset edges are artifacts:
-- - Jan 2017: +79,900% (Dec 2016 had only 1 order — partial data)
-- - Sep 2018: -99.75% (dataset was extracted mid-September)
--
-- Lesson: Always filter edge months when analyzing trends.
-- WHERE the_month > '2016-12-01' AND the_month < '2018-09-01'
-- ============================================
