-- ============================================
-- Query 5: Average Delivery Time by State
-- ============================================
-- Business Question:
-- What is the average time between order purchase and delivery
-- for each customer state? Which states have the slowest/fastest delivery?
-- ============================================

SELECT
    c.customer_state AS customer_state,
    ROUND(AVG(o.order_delivered_customer_date::DATE - o.order_purchase_timestamp::DATE), 2) AS avg_days_to_deliver
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY customer_state
ORDER BY avg_days_to_deliver DESC;

-- ============================================
-- Key Concepts:
-- - Date subtraction for duration calculation
-- - WHERE IS NOT NULL to exclude undelivered orders
-- - AVG for efficiency metric (not SUM for volume)
--
-- Key Insight:
-- RR (Roraima, remote Amazon) has slowest delivery (~30 days).
-- SP (São Paulo) has fastest delivery (~10 days) despite highest volume.
-- Infrastructure and logistics matter more than order volume.
--
-- Common Mistake Avoided:
-- Using SUM of delivery days would show SP as "slowest" because
-- it has the most orders. Always use AVG for efficiency metrics.
-- ============================================
