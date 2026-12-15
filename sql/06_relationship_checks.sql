-- 02_relationship_checks.sql
-- Purpose: find orphans (child rows whose parent row does not exist).
-- Pattern: LEFT JOIN child -> parent, keep rows where the PARENT key IS NULL.
-- Expected result for every check: 0
-- NOTE: fill in each result after re-running with the corrected queries below.

-- 1. order_items -> orders
SELECT COUNT(*) AS orphan_items
FROM order_items oi
LEFT JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_id IS NULL;
-- Result: ___

-- 2. order_items -> products
SELECT COUNT(*) AS orphan_items
FROM order_items oi
LEFT JOIN products p ON p.product_id = oi.product_id
WHERE p.product_id IS NULL;
-- Result: ___

-- 3. order_items -> sellers
SELECT COUNT(*) AS orphan_items
FROM order_items oi
LEFT JOIN sellers s ON s.seller_id = oi.seller_id
WHERE s.seller_id IS NULL;
-- Result: ___

-- 4. orders -> customers
SELECT COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
-- Result: ___

-- 5. order_payments -> orders
SELECT COUNT(*) AS orphan_payments
FROM order_payments op
LEFT JOIN orders o ON o.order_id = op.order_id
WHERE o.order_id IS NULL;
-- Result: ___

-- 6. order_reviews -> orders
SELECT COUNT(*) AS orphan_reviews
FROM order_reviews r
LEFT JOIN orders o ON o.order_id = r.order_id
WHERE o.order_id IS NULL;
-- Result: ___

-- 7. products -> product_category_name_translation
-- 7a. products with no category name at all
SELECT COUNT(*) AS null_category_products
FROM products
WHERE product_category_name IS NULL;
-- Result (before fix): 610

-- 7b. categories in products with no translation row
SELECT p.product_category_name, COUNT(*) AS products
FROM products p
LEFT JOIN product_category_name_translation pt
       ON pt.product_category_name = p.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND pt.product_category_name IS NULL
GROUP BY p.product_category_name;
-- Result (before fix): portateis_cozinha_e_preparadores_de_alimentos = 10, pc_gamer = 3
