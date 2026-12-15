# Project Title

One-paragraph summary: what business question does this project answer?

## Business questions
1. ...
2. ...

## Tech stack
- PostgreSQL (data storage and cleaning)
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
(Fill in at the end.)

## Team
- Name 1 (role)
- Name 2 (role)
