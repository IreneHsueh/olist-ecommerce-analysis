-- Data Cleaning: Order Date Formatting
-- Purpose: Prepare order dates for delivery performance analysis.
-- Issue: Original date format (YYYY/M/D) is not recognized by SQLite date functions.
-- Solution: Convert purchase and delivery dates into YYYY-MM-DD.
-- Method: Use SUBSTR(), INSTR(), CAST(), and PRINTF().
-- Filter: Include delivered orders with non-empty delivery dates.
-- Output: orders_formatted_date view.
     
CREATE VIEW orders_formatted_date AS
SELECT order_id, customer_id, order_status, 
                printf('%s-%02d-%02d', purchase_year, purchase_month, purchase_day) AS purchase_date,
                        printf('%s-%02d-%02d', delivered_year, delivered_month, delivered_day) AS delivered_date 
FROM (
    SELECT o.order_id, o.customer_id, o.order_status,
            --formatted order_purchase_timestamp
            substr(o.order_purchase_timestamp, 1, 4) AS purchase_year, 
                    CAST(substr(o.order_purchase_timestamp, 6) AS INTEGER) AS purchase_month, 
                        CAST(substr(substr(o.order_purchase_timestamp, 6), 
                            instr(substr(o.order_purchase_timestamp, 6), '/') + 1) AS INTEGER) AS purchase_day,
            --formatted order_delivered_customer_date
            substr(o.order_delivered_customer_date, 1, 4) AS delivered_year, 
                    CAST(substr(o.order_delivered_customer_date, 6) AS INTEGER) AS delivered_month, 
                        CAST(substr(substr(o.order_delivered_customer_date, 6), 
                            instr(substr(o.order_delivered_customer_date, 6), '/') + 1) AS INTEGER) AS delivered_day
    FROM orders o
    WHERE o.order_status = 'delivered' 
    AND o.order_delivered_customer_date IS NOT NULL
    AND TRIM(o.order_delivered_customer_date) <> ''
) AS new_date;