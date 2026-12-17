# Data quality notes

## Delivered orders base
- 99,441 orders; `order_id` is unique.
- 96,478 have status `delivered`. 8 of them have no customer delivery date and are excluded, leaving 96,470.
- 1 delivered order had no carrier date; it was filled from the customer delivery date. This makes its transit time zero.
- Delivery date nulls remain for canceled and unapproved orders.

## Product categories
- `products`: 610 null categories set to `unknown`.
- Translation table: started with 71 rows (no nulls or duplicates). Added `pc_gamer` (3 products), `portateis_cozinha_e_preparadores_de_alimentos` (10 products, mapped to `portable_kitchen_appliances`) and `unknown`. Now 74 rows.

## Relationships
- Relationship and orphan-row checks were run on 2026-12-15; geolocation was checked on 2026-12-16.
- Geolocation: 1,000,163 rows, 19,015 distinct zip prefixes. Built `geolocation_zip`.
- 278 customers have a zip prefix with no geolocation match.
- 7 sellers have no geolocation match.

## Late flag
- Compared on dates only. Recheck against `is_late` found 0 mismatches. 6,534 of 96,470 orders are late (6.77%).

## Keys and duplicates
- Checked on 2026-12-16: all clean.

## Date range
- The December 2026 estimated date noted earlier was an error.
