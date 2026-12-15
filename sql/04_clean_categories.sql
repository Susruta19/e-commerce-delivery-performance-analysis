-- 04_clean_categories.sql
-- Date: 2026-12-14
-- Purpose: replace null product_category_name with 'unknown'; map names to English
-- BEFORE running: count nulls and distinct values, note them in LOG.md

-- SELECT COUNT(*) FROM products WHERE product_category_name IS NULL;
-- SELECT COUNT(DISTINCT product_category_name) FROM products;

-- UPDATE products SET product_category_name = 'unknown' WHERE product_category_name IS NULL;

-- English mapping: translation table or manual CASE? Note the source in LOG.md
-- Check for categories with no translation after the update
