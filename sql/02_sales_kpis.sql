-- Analysis 02: Monthly Sales KPIS
-- Question: How do monthly sales KPIS change?
-- Revenue = SUM(price)
-- Orders = COUNT(DISTINCT order_id)
-- AOV = Revenue / Orders


SELECT printf('%s-%02d', substr(o.order_purchase_timestamp, 1, 4), CAST (substr(o.order_purchase_timestamp, 6) AS INTEGER) ) AS Month,
       sum(oi.price) AS monthly_revenue, count(DISTINCT o.order_id) AS total_orders,
       ROUND(sum(oi.price) / count(DISTINCT o.order_id), 2) AS AOV
  FROM orders o
       INNER JOIN
       order_items oi ON o.order_id = oi.order_id
 WHERE o.order_status = 'delivered'
 GROUP BY Month
 ORDER BY Month;
