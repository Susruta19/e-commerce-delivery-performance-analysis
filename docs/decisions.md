# Decisions

One row per decision that changes the data or the analysis.

| Date | Decision | Reason | Rows affected | SQL file |
|---|---|---|---|---|
| 2026-12-14 | Replace null product_category_name with 'unknown' | Keep the rows instead of dropping them | ? | sql/04_clean_categories.sql |
