CREATE EXTENSION IF NOT EXISTS unaccent;
DROP TABLE IF EXISTS geolocation_zip;

CREATE TABLE geolocation_zip AS
WITH dedup AS (SELECT DISTINCT * FROM geolocation)
SELECT geolocation_zip_code_prefix AS zip_prefix,
       mode() WITHIN GROUP (ORDER BY unaccent(lower(trim(geolocation_city)))) AS city,
       mode() WITHIN GROUP (ORDER BY geolocation_state) AS state,
       AVG(geolocation_lat) AS lat,
       AVG(geolocation_lng) AS lng
FROM dedup
GROUP BY geolocation_zip_code_prefix;

ALTER TABLE geolocation_zip ADD PRIMARY KEY (zip_prefix);

SELECT COUNT(*) AS orphan_customers FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM geolocation_zip g WHERE g.zip_prefix = c.customer_zip_code_prefix);

SELECT COUNT(*) AS orphan_sellers FROM sellers s
WHERE NOT EXISTS (SELECT 1 FROM geolocation_zip g WHERE g.zip_prefix = s.seller_zip_code_prefix);
