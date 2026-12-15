-- 03_fix_product_categories.sql
-- Purpose: make every product's category translatable.
-- Safe to re-run: inserts skip rows that already exist; the UPDATE only touches NULLs.

-- Step 1: add the two categories that exist in products but not in the translation table
INSERT INTO product_category_name_translation
       (product_category_name, product_category_name_english)
SELECT v.pt, v.en
FROM (VALUES
        ('pc_gamer', 'pc_gamer'),
        ('portateis_cozinha_e_preparadores_de_alimentos', 'portable_kitchen_appliances')
     ) AS v(pt, en)
WHERE NOT EXISTS (
    SELECT 1 FROM product_category_name_translation t
    WHERE t.product_category_name = v.pt
);

-- Step 2: label products with no category as 'unknown'
-- Before: 610 NULL categories
UPDATE products
SET product_category_name = 'unknown'
WHERE product_category_name IS NULL;

-- Step 3: make 'unknown' translatable so these products do not become orphans
INSERT INTO product_category_name_translation
       (product_category_name, product_category_name_english)
SELECT 'unknown', 'unknown'
WHERE NOT EXISTS (
    SELECT 1 FROM product_category_name_translation
    WHERE product_category_name = 'unknown'
);

-- Verification
SELECT COUNT(*) AS translation_rows FROM product_category_name_translation;
-- Expected: 74 (71 original + 2 added + 'unknown')

SELECT COUNT(*) AS null_categories FROM products WHERE product_category_name IS NULL;
-- Expected: 0

SELECT COUNT(*) AS unknown_categories FROM products WHERE product_category_name = 'unknown';
-- Expected: 610

SELECT p.product_category_name, COUNT(*) AS orphan_rows
FROM products p
LEFT JOIN product_category_name_translation pt
       ON pt.product_category_name = p.product_category_name
WHERE pt.product_category_name IS NULL
GROUP BY p.product_category_name;
-- Expected: 0 rows (confirmed)
