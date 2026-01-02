-- ============================================
-- Query 6: Seller Performance
-- ============================================
-- Business Question:
-- Who are the top 10 sellers by total revenue?
-- How many orders has each fulfilled?
-- ============================================

SELECT
    sls.seller_id AS seller,
    SUM(oi.price) AS revenue,
    COUNT(DISTINCT oi.order_id) AS orders_fulfilled
FROM sellers sls
JOIN order_items oi ON sls.seller_id = oi.seller_id
GROUP BY seller
ORDER BY revenue DESC
LIMIT 10;

-- ============================================
-- Key Concepts:
-- - COUNT(DISTINCT order_id) for unique orders
-- - COUNT(order_id) would count items, not orders
--
-- Key Insight:
-- The distinction between COUNT and COUNT(DISTINCT) matters.
-- One order can have multiple items from the same seller.
-- - COUNT(order_id) = items sold
-- - COUNT(DISTINCT order_id) = orders fulfilled
-- Always ask: am I counting rows or distinct things?
-- ============================================
