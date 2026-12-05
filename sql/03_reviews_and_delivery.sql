-- 03. Customer Satisfaction and Delivery Performance
-- Objective: Compare customer reviews by delivery performance.

WITH delivery_data AS (
    SELECT
        order_id,
        CASE
            WHEN CAST(order_delivered_customer_date AS TIMESTAMP)
               > CAST(order_estimated_delivery_date AS TIMESTAMP)
            THEN 'Late'
            ELSE 'On time or early'
        END AS delivery_performance
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
),

reviews_per_order AS (
    SELECT
        order_id,
        AVG(review_score) AS average_review_score
    FROM olist_order_reviews_dataset
    GROUP BY order_id
)

SELECT
    d.delivery_performance,
    COUNT(*) AS reviewed_orders,
    ROUND(AVG(r.average_review_score), 2) AS avg_review_score
FROM delivery_data d
INNER JOIN reviews_per_order r
    ON d.order_id = r.order_id
GROUP BY d.delivery_performance;
