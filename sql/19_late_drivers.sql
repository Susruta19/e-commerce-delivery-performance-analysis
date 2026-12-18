-- Q1: where does the time go for late vs on-time orders?
SELECT
    d.is_late,
    COUNT(*) AS orders,
    ROUND(AVG(o.order_delivered_carrier_date::date - o.order_purchase_timestamp::date), 2) AS seller_days,
    ROUND(AVG(o.order_delivered_customer_date::date - o.order_delivered_carrier_date::date), 2) AS transit_days,
    ROUND(AVG(o.order_estimated_delivery_date::date - o.order_purchase_timestamp::date), 2) AS promised_days,
    ROUND(AVG(o.order_delivered_customer_date::date - o.order_purchase_timestamp::date), 2) AS actual_total_days
FROM delivered_orders d
JOIN orders o ON d.order_id = o.order_id
WHERE o.order_delivered_carrier_date IS NOT NULL
GROUP BY d.is_late;
-- Result: on time 3.01 / 7.93 / 24.45 / 10.94; late 6.04 / 27.87 / 23.29 / 33.91
