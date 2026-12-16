-- 0 means the key is unique
SELECT 'customers' AS tbl, COUNT(*) - COUNT(DISTINCT customer_id) AS extra_rows FROM customers
UNION ALL SELECT 'orders', COUNT(*) - COUNT(DISTINCT order_id) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) - COUNT(DISTINCT (order_id, order_item_id)) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) - COUNT(DISTINCT (order_id, payment_sequential)) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) - COUNT(DISTINCT (review_id, order_id)) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) - COUNT(DISTINCT product_id) FROM products
UNION ALL SELECT 'sellers', COUNT(*) - COUNT(DISTINCT seller_id) FROM sellers
UNION ALL SELECT 'translation', COUNT(*) - COUNT(DISTINCT product_category_name) FROM product_category_name_translation;

SELECT order_id, COUNT(*) FROM order_reviews GROUP BY order_id HAVING COUNT(*) > 1;
