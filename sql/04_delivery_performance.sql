-- Analysis 04: Delivery Performance by Region
-- Question: Which regions have longer delivery times?
-- Delivery Days = Delivered Date - Purchase Date
-- Average Delivery Days = AVG(Delivery Days)
-- Total Orders = COUNT(DISTINCT order_id)
-- Group By = Customer State
-- Filter = Delivered orders only

SELECT c.customer_state, ROUND( AVG(julianday(ofd.delivered_date)- julianday(ofd.purchase_date)), 2) AS avg_delivery_days, 
        COUNT(DISTINCT ofd.order_id) AS total_order FROM orders_formatted_date ofd
INNER JOIN customers c 
ON c.customer_id = ofd.customer_id
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;