-- Data Cleaning: Order Date Formatting
-- Purpose: Prepare order dates for delivery performance and review analysis.
-- Issue: Date strings in the imported data use YYYY/M/D formatting.
-- Solution: Convert purchase, actual delivery, and estimated delivery dates to YYYY-MM-DD.
-- Method: Use SUBSTR(), INSTR(), CAST(), and PRINTF().
-- Filter: Delivered orders with non-empty actual delivery dates.
-- Output: orders_formatted_date view.

DROP VIEW IF EXISTS orders_formatted_date;

CREATE VIEW orders_formatted_date AS
SELECT order_id, customer_id, order_status, 
                printf('%s-%02d-%02d', purchase_year, purchase_month, purchase_day) AS purchase_date,
                        printf('%s-%02d-%02d', delivered_year, delivered_month, delivered_day) AS delivered_date,
                            printf('%s-%02d-%02d', estimated_year, estimated_month, estimated_day) AS estimated_date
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
                            instr(substr(o.order_delivered_customer_date, 6), '/') + 1) AS INTEGER) AS delivered_day,
            --formatted order_estimated_delivery_date
            substr(o.order_estimated_delivery_date, 1, 4) AS estimated_year, 
                    CAST(substr(o.order_estimated_delivery_date, 6) AS INTEGER) AS estimated_month, 
                        CAST(substr(substr(o.order_estimated_delivery_date, 6), 
                            instr(substr(o.order_estimated_delivery_date, 6), '/') + 1) AS INTEGER) AS estimated_day
            
    FROM orders o
    WHERE o.order_status = 'delivered' 
    AND o.order_delivered_customer_date IS NOT NULL
    AND TRIM(o.order_delivered_customer_date) <> ''
) AS new_date;