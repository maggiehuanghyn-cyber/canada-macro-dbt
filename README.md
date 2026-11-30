# canada_macro — self-directed dbt + DuckDB project

Public World Bank data for Canada, 2015–2025 (GDP, exports, imports, inflation).
No CEIC data. No API key. Built as a weekend starter, Sat 28 – Sun 29 Nov 2026.

## Run it (about 4–6 hours total)

```bash
python3 -m venv venv && source venv/bin/activate
pip install dbt-duckdb
python3 scripts/fetch_world_bank.py   # writes seeds/*.csv
dbt seed
dbt run
dbt test
dbt docs generate
```

If `profiles.yml` is in this folder, run dbt with `--profiles-dir .` the first time,
or copy it to `~/.dbt/profiles.yml`.

## What is in here

- `scripts/fetch_world_bank.py` — pulls the four World Bank indicators into `seeds/`
- `models/staging/` — `stg_gdp`, `stg_trade`, `stg_inflation` (views)
- `models/marts/` — `mart_canada_macro` (one row per year, with trade balance)
  and `mart_period_comparison` (2015–2019 average vs 2020–2025 average)
- `models/schema.yml` — `unique` / `not_null` tests on year / period

## What it proves — and what it does not

Proves: dbt models, `ref()`, staging/mart layers, schema tests, docs/lineage, GitHub.
Does NOT prove: dbt on Snowflake/BigQuery, Sigma, Looker, or work A/B testing.
The period comparison is a simple before/after comparison, not an A/B experiment —
do not call it one on the resume.

## Resume line (only after it is on GitHub)

Under Projects, not under CEIC:

`Self-directed dbt Project, Nov 2026 — Built dbt + DuckDB models on public World Bank Canada data (2015–2025); staging + mart layers, schema tests, docs/lineage on GitHub.`

## Status

Scaffolded 2026-11-27 (Fri evening, Toronto). Not yet run, no data fetched,
no GitHub repo created. Affirm / OMERS applications still come first —
this is a weekend side-track, not a reason to delay the message to Andresa Andrade.
