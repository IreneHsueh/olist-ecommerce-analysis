-- Analysis 04: Late Deliveries vs. Review Scores
-- Question: What is the relationship between late deliveries and customer review scores?
-- Delivery Status = Late if Delivered Date > Estimated Date
-- Average Review Score = AVG(review_score)
-- Total Orders = COUNT(*)

SELECT delivery_status, COUNT(*) AS total_order, ROUND(AVG(avg_review_score), 2) AS avg_reviews_score
FROM(
    SELECT ofd.order_id, r.avg_review_score, 
        CASE WHEN ofd.delivered_date > ofd.estimated_date
            THEN 'Late'
                ELSE 'On Time'
        END AS delivery_Status
    FROM orders_formatted_date ofd
    INNER JOIN (
        SELECT order_id, AVG(review_score) AS avg_review_score
        FROM order_reviews
        GROUP BY order_id
    ) r
    ON ofd.order_id = r.order_id
    WHERE julianday(ofd.estimated_date) IS NOT NULL
    AND julianday(ofd.delivered_date) IS NOT NULL
) AS delivery_reviews
GROUP BY delivery_status
ORDER BY avg_reviews_score DESC;


