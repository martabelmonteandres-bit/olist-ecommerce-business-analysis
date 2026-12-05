-- 05. Late Deliveries by Customer State
-- Objective: Compare delivery performance across Brazilian states.

SELECT
    c.customer_state,
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN CAST(o.order_delivered_customer_date AS TIMESTAMP)
               > CAST(o.order_estimated_delivery_date AS TIMESTAMP)
            THEN 1
            ELSE 0
        END
    ) AS late_orders,

    ROUND(
        SUM(
            CASE
                WHEN CAST(o.order_delivered_customer_date AS TIMESTAMP)
                   > CAST(o.order_estimated_delivery_date AS TIMESTAMP)
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_percentage

FROM olist_orders_dataset o

INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY c.customer_state
ORDER BY late_percentage DESC;
