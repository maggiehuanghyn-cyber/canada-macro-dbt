{{ config(materialized='view') }}

-- Staging: GDP for Canada, from the World Bank seed.
-- One SELECT, clean types, rename to plain English.
select
    cast(year as integer) as year,
    cast(value as double) as gdp_usd
from {{ ref('canada_gdp') }}
where indicator = 'NY.GDP.MKTP.CD'
