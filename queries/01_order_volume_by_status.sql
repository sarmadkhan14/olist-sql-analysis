-- ============================================
-- Query 1: Order Volume by Status
-- ============================================
-- Business Question:
-- How many orders are in each status (delivered, shipped, canceled, etc.)?
-- What percentage of total orders does each status represent?
-- This helps us check if the delivery system flow is working correctly.
-- ============================================

SELECT
    order_status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*)::DECIMAL / SUM(COUNT(*)) OVER () * 100, 2) AS percentage
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- ============================================
-- Key Concepts:
-- - SUM(COUNT(*)) OVER () calculates total across all rows
-- - ::DECIMAL casts integer to decimal for accurate division
-- - Window function without PARTITION BY applies to entire result set
--
-- Key Insight:
-- 97% of orders are delivered successfully, indicating a healthy
-- fulfillment pipeline. The remaining 3% (canceled, processing, etc.)
-- represent areas for potential investigation.
-- ============================================
