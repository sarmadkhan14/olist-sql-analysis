-- ============================================
-- Query 9: Cumulative Revenue by Month
-- ============================================
-- Business Question:
-- Show the cumulative (running) total of revenue by month.
-- Each row should show that month's revenue plus all previous months.
-- ============================================

WITH monthly_revenue AS (
    SELECT 
        DATE_TRUNC('month', o.order_purchase_timestamp)::DATE AS the_month,
        SUM(op.payment_value) AS revenue
    FROM orders o
    JOIN order_payments op ON o.order_id = op.order_id
    GROUP BY the_month
)
SELECT
    the_month,
    revenue,
    SUM(revenue) OVER (ORDER BY the_month) AS cumulative_revenue
FROM monthly_revenue
ORDER BY the_month;

-- ============================================
-- Key Concepts:
-- - SUM() OVER (ORDER BY ...) creates running total
-- - Without PARTITION BY, it accumulates across all rows
-- - Two-step pattern: aggregate first (CTE), then window function
--
-- Key Insight:
-- Running totals show growth trajectory over time.
-- Useful for tracking progress toward annual targets
-- or identifying when cumulative metrics hit milestones.
--
-- Note: You cannot put expressions like DATE_TRUNC directly
-- inside OVER() — only PARTITION BY and ORDER BY are allowed.
-- ============================================
