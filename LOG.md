# Project Log

## 2026-12-13 (backfilled on 12-15)
**Goal:** Get the raw data into PostgreSQL
**What we did:** Loaded the dataset and created all tables.
**Findings:** (none yet)
**Decisions:** [fill in: data types, table names, how files were loaded]
**Open questions:** None noted
**Next:** Understand table structure and relationships

## 2026-12-14 (backfilled on 12-15)
**Goal:** Understand the data structure and begin cleaning
**What we did:**
- Reviewed table structures and relationships
- Orders: rows with customer delivery date but no courier date were updated [HOW?]
- product_category_name: checked nulls and distinct values
**Findings:** [HOW MANY nulls? how many distinct categories?]
**Decisions:**
- Replace null category names with "unknown"
- Map category names to English
**Open questions:** [fill in]
**Next:** Finish null replacement and English mapping, then verify

## 2026-12-15

**Goal:** confirm the delivered-orders base list, then start validating data quality across tables.

**Done**
- Order counts: 99441 total orders, order_id unique. 96470 orders match the delivered definition; 8 have status delivered but no customer delivery date (excluded, since lateness cannot be judged). 96470 + 8 = 96478 = all orders with status delivered, so the base list reconciles.
- Translation table: 71 rows, no nulls, no duplicate Portuguese names.
- Found 2 categories in products with no translation: pc_gamer (3 products) and portateis_cozinha_e_preparadores_de_alimentos (10 products). They are genuine categories, not misspellings of existing ones. Added both to the translation table.
- 610 products had a NULL category name. Labeled them 'unknown' and added 'unknown' to the translation table (now 74 rows). Orphan check now returns 0 rows.

**Mistake caught:** my first orphan checks tested the child table's key for NULL instead of the parent's key, so the zeros proved nothing. Rewrote them to test the parent key. Re-run pending.

**Decisions**
- Exclude the 8 orders with no customer delivery date from lateness analysis.
- Fix missing translations by adding the categories, not by remapping to the nearest existing category.
- Label null categories 'unknown' so those products stay in the analysis.

**What I learned:**
-Nulls come in different forms. A real NULL, an empty string, and a placeholder like 'unknown' can all mean "no value", but SQL treats each one differently. COUNT(column) skips nulls, COUNT(DISTINCT ...) ignores them, and GROUP BY puts them in one group. A join never matches NULL = NULL.
-A fix can create a new problem. Relabeling the 610 null categories as 'unknown' would have turned them into orphans in the translation table if I hadn't also added 'unknown' there. I need to re-run the check after every fix.
-A check that returns 0 isn't necessarily correct. My first orphan queries tested the wrong column, so they returned 0 no matter what. I should confirm a check can actually find a problem before I trust it.

**Next**
- Re-run corrected relationship checks 1 to 6 and fill in the results in sql/02_relationship_checks.sql
- Translation checks: empty text, duplicate English names
- Consistency checks: timestamp order, state codes, review scores
- Orders table reliability, then the late flag

  ## 2026-12-16

**Goal:** check keys, duplicates and dates, then label orders late or on time.

**Done**
- Checked keys for duplicates (on the raw CSVs).
- Built geolocation_zip (one row per zip prefix).
- Ran zip orphan checks for customers and sellers.
- Ran date checks on delivered orders.
- Created the delivered_orders view with days_late and is_late.

**Findings**
- Only geolocation has duplicates (261,831 identical rows in the raw CSV).
- 547 orders have more than one review.
- 278 customers and 7 sellers have no matching zip in geolocation.
- 0 orders delivered before purchase; 23 delivered before the carrier date.
- 6,534 of 96,470 delivered orders were late (about 6.8%).

**Decisions**
- Keep unmatched customers and sellers, and the 23 date anomalies.
- Late means the delivery date is after the estimated date (dates, not timestamps).

**What I learned:** 
- Real-world data is messy, and working with it is better practice than working with a perfectly clean dataset.
- Geolocation can be confusing, but structuring it as one row per zip prefix makes it much easier to use reliably.

**Next:** business question 1, what drives late deliveries and how they affect review scores.

## 2026-12-17

**Done**
- Verified the late flag with a date-only comparison: 0 mismatches.
- Built `monthly_purchase_metrics`; totals reconcile (96,470 delivered, 6,534 late).
- Worst months (100+ orders): Mar 2018 18.96% (1,328 of 7,003), Feb 2018 14.13% (926 of 6,555), Nov 2017 12.40% (904 of 7,288).
- Pulled average seller, transit and promised days by month.

**Observations (averages only, not proof of cause)**
- Nov 2017 vs Oct: transit 8.4 to 11.1 days, seller 3.3 to 4.0.
- Feb 2018 vs Jan: transit 10.5 to 13.4 days, promised 26.9 to 25.2.
- Mar 2018 vs Feb: transit about flat (13.4 to 13.0), promised 25.2 to 22.7.

**Next**
- Late rate by customer state.

**What I learned**
- How to turn a business question into a query, e.g. "are late deliveries getting worse?" into a monthly late rate.
- How to use views to save query logic and reuse it for follow-up questions.
- To reconcile totals (96,470 delivered, 6,534 late) before trusting a result.

**State and category**
- Built `state_late_metrics` (totals match: 96,470 / 6,534).
- Built `category_late_metrics` (97,268 / 6,551; orders with several categories count in each).
- Audio has the highest late rate among categories with 100+ orders (11.78%); bed_bath_table has the most late orders (689).

**Questions 1 and 5**
- Late orders average 2.27 stars vs 4.29 on time (62.4% vs 9.2% low scores).
- About 87% of the extra days late orders take are carrier transit (27.9 vs 7.9 days); seller handling adds about 3 days.
- All five business questions have results; findings and limitations are in `docs/findings.md`.

