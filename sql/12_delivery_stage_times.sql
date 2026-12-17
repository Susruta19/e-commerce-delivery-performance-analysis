-- Average days per stage, by purchase month
SELECT DATE_TRUNC('month', order_purchase_timestamp) AS month,
       AVG(order_delivered_carrier_date::date - order_purchase_timestamp::date) AS seller_days,
       AVG(order_delivered_customer_date::date - order_delivered_carrier_date::date) AS transit_days,
       AVG(order_estimated_delivery_date::date - order_purchase_timestamp::date) AS promised_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY 1
ORDER BY 1;
