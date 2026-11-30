{{ config(materialized='table') }}

-- Mart: one row per year, Canada macro indicators + trade balance.
select
    g.year,
    g.gdp_usd,
    t.exports_usd,
    t.imports_usd,
    t.exports_usd - t.imports_usd as trade_balance_usd,
    i.inflation_pct
from {{ ref('stg_gdp') }} as g
left join {{ ref('stg_trade') }} as t
    on g.year = t.year
left join {{ ref('stg_inflation') }} as i
    on g.year = i.year
order by g.year
