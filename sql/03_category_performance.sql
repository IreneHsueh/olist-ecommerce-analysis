-- Analysis 03: Product Category Performance
-- Question: Which product categories generate the highest revenue?
-- Revenue: SUM(order_items.price)
-- Filter: Delivered orders only
-- Currency: BRL; Freight excluded 

SELECT ROUND(sum(oi.price), 2) AS Total_Revenue, ct.product_category_name_english AS Category
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct 
ON p.product_category_name = ct.product_category_name
INNER JOIN orders o
ON oi.order_id = o.order_id 
WHERE o.order_status = 'delivered'
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC