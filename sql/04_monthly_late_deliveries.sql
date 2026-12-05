-- 04. Monthly Late Deliveries
-- Objective: Track late delivery rates over time.

SELECT
    DATE_TRUNC(
        'month',
        CAST(order_purchase_timestamp AS TIMESTAMP)
    ) AS purchase_month,

    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN CAST(order_delivered_customer_date AS TIMESTAMP)
               > CAST(order_estimated_delivery_date AS TIMESTAMP)
            THEN 1
            ELSE 0
        END
    ) AS late_orders,

    ROUND(
        SUM(
            CASE
                WHEN CAST(order_delivered_customer_date AS TIMESTAMP)
                   > CAST(order_estimated_delivery_date AS TIMESTAMP)
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_percentage

FROM olist_orders_dataset

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL

GROUP BY purchase_month
ORDER BY purchase_month;
