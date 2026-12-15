# E-Commerce Delivery Performance Analysis

One-paragraph summary: what business question does this project answer?

## Business questions
1. What drives late deliveries in this marketplace, and how much do they hurt customer satisfaction?
2. What share of delivered orders arrive after the estimated date, and has that changed month to month?
3. Which customer states have the highest late-delivery rate?
4. Which product categories (in English) are delivered late most often?
5. Do late orders get lower review scores than on-time ones, and by how much?

Definitions:
-> delivered : order_status=delivered and delivery timestamps are not null
-> late : order_delivered_customer_date > order_estimated_delivery_date

## Tech stack
- PostgreSQL (data storage and cleaning)
- SQL
- Python (analysis, visualisation)
- Git / GitHub (version control)

## Repo structure
```
data/raw/         original files, never edited (not committed)
data/processed/   cleaned exports (not committed)
sql/              numbered SQL scripts, run in order
notebooks/        Jupyter notebooks for analysis
docs/             data dictionary and decisions
reports/          final findings and figures
LOG.md            daily work log
```

## How to reproduce
1. Create a database: `createdb project_db`
2. Copy `.env.example` to `.env` and fill in your credentials
3. Run the scripts in `sql/` in numeric order
4. Open the notebooks in `notebooks/`

## Key findings

## Author
Mayaluri Susruta Reddy
