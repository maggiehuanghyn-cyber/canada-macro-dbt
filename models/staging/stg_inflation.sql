{{ config(materialized='view') }}

-- Staging: consumer-price inflation for Canada (annual %).
select
    cast(year as integer) as year,
    cast(value as double) as inflation_pct
from {{ ref('canada_inflation') }}
where indicator = 'FP.CPI.TOTL.ZG'
