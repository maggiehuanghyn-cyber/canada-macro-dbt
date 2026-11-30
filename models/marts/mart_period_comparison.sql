{{ config(materialized='table') }}

-- Simple before/after comparison: 2015-2019 average vs 2020-2025 average.
-- Labelled honestly as a period comparison, NOT an A/B experiment.
select
    case
        when year between 2015 and 2019 then '2015-2019'
        when year between 2020 and 2025 then '2020-2025'
    end as period,
    avg(gdp_usd) as avg_gdp_usd,
    avg(exports_usd) as avg_exports_usd,
    avg(imports_usd) as avg_imports_usd,
    avg(trade_balance_usd) as avg_trade_balance_usd,
    avg(inflation_pct) as avg_inflation_pct,
    count(*) as years_in_period
from {{ ref('mart_canada_macro') }}
where year between 2015 and 2025
group by 1
order by 1
