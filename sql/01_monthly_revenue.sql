-- Analysis 01: Monthly Revenue
-- Question: How has monthly revenue changed over time?
-- Revenue: SUM(order_items.price)
-- Includes delivered orders only
-- Excludes freight; Currency: BRL

SELECT printf('%s-%02d', 
            substr(o.order_purchase_timestamp, 1, 4), 
            CAST(substr(o.order_purchase_timestamp, 6) AS INTEGER)) AS Month, sum(oi.price) AS monthly_revenue from orders o
INNER JOIN order_items oi 
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY Month
ORDER BY Month
