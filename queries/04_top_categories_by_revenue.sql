-- ============================================
-- Query 4: Top 10 Product Categories by Revenue
-- ============================================
-- Business Question:
-- Which product categories generate the most revenue?
-- ============================================

SELECT
    pcnt.product_category_name_english AS product_name,
    SUM(oi.price) AS total_revenue
FROM order_items oi
JOIN products prd ON oi.product_id = prd.product_id
JOIN product_category_name_translation pcnt 
    ON prd.product_category_name = pcnt.product_category_name  
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- ============================================
-- Key Concepts:
-- - Multi-table JOINs (3 tables)
-- - Using order_items.price for product-level revenue
--   (vs order_payments.payment_value for total collected)
--
-- Key Insight:
-- health_beauty is the top revenue category.
-- Understanding what "revenue" means matters:
-- - order_items.price = product sales
-- - order_payments.payment_value = amount collected (includes shipping)
-- Always clarify the business definition.
-- ============================================
