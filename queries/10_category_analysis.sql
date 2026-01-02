-- ============================================
-- Query 10: Comprehensive Category Analysis
-- ============================================
-- Business Question:
-- For each product category, show:
-- 1. Total revenue
-- 2. Number of orders
-- 3. Average order value
-- 4. Category rank by revenue
-- 5. Percentage of total revenue
-- 6. Cumulative percentage (for Pareto analysis)
-- Only include categories with at least 100 orders.
-- ============================================

WITH basic_metrics AS (
    SELECT 
        pcnt.product_category_name_english AS category_name,
        SUM(oi.price) AS total_revenue,
        COUNT(DISTINCT oi.order_id) AS total_orders,
        ROUND(SUM(oi.price) / COUNT(DISTINCT oi.order_id)::DECIMAL, 2) AS average_order_value
    FROM order_items oi
    JOIN products pd ON oi.product_id = pd.product_id
    JOIN product_category_name_translation pcnt 
        ON pd.product_category_name = pcnt.product_category_name
    GROUP BY category_name
    HAVING COUNT(DISTINCT oi.order_id) >= 100 
),
with_percentage AS (
    SELECT
        category_name,
        total_revenue,
        total_orders,
        average_order_value,
        DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
        ROUND((total_revenue::DECIMAL / SUM(total_revenue) OVER()) * 100, 2) AS percentage_revenue
    FROM basic_metrics
)
SELECT
    category_name,
    total_revenue,
    total_orders,
    average_order_value,
    revenue_rank,
    percentage_revenue,
    SUM(percentage_revenue) OVER (ORDER BY total_revenue DESC) AS cumulative_pct
FROM with_percentage
ORDER BY total_revenue DESC
LIMIT 15;

-- ============================================
-- Key Concepts:
-- - Multi-table JOINs (3 tables)
-- - GROUP BY with multiple aggregates
-- - HAVING for filtering groups (vs WHERE for rows)
-- - DENSE_RANK() for ranking with no gaps
-- - Multiple CTEs to avoid nesting window functions
-- - Cumulative percentage for Pareto analysis
--
-- Key Insight:
-- Top 5 categories = 52% of revenue (Pareto principle)
-- 1. health_beauty (12.14%)
-- 2. watches_gifts (11.62%)
-- 3. bed_bath_table (10.00%)
-- 4. sports_leisure (9.53%)
-- 5. computers_accessories (8.80%)
--
-- Business Implication:
-- Focus inventory, marketing, and logistics on these five
-- categories for maximum impact. Everything else is secondary.
--
-- Technical Note:
-- Window functions cannot be nested. Using multiple CTEs
-- (basic_metrics → with_percentage → final SELECT) allows
-- us to chain window function results.
-- ============================================
