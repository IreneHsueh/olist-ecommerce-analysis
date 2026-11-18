SELECT printf('%s-%02d', 
            substr(o.order_purchase_timestamp, 1, 4), 
            CAST(substr(o.order_purchase_timestamp, 6) AS INTEGER)) AS Month, sum(oi.price) AS monthly_revenue from orders o
INNER JOIN order_items oi 
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY Month
ORDER BY Month