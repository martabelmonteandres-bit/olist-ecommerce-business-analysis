-- 02. Delivery Performance
-- Objective: Calculate average delivery time and late delivery rate.

SELECT
    COUNT(*) AS total_delivered,

    ROUND(
        AVG(
            DATE_DIFF(
                'second',
                CAST(order_purchase_timestamp AS TIMESTAMP),
                CAST(order_delivered_customer_date AS TIMESTAMP)
            ) / 86400.0
        ),
        2
    ) AS average_delivery_days,

    SUM(
        CASE
            WHEN CAST(order_delivered_customer_date AS TIMESTAMP)
               > CAST(order_estimated_delivery_date AS TIMESTAMP)
            THEN 1
            ELSE 0
        END
    ) AS late_orders

FROM olist_orders_dataset

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;
