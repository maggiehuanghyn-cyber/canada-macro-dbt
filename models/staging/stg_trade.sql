{{ config(materialized='view') }}

-- Staging: exports and imports for Canada, pivoted to one row per year.
select
    cast(year as integer) as year,
    max(case when indicator = 'NE.EXP.GNFS.CD' then cast(value as double) end) as exports_usd,
    max(case when indicator = 'NE.IMP.GNFS.CD' then cast(value as double) end) as imports_usd
from {{ ref('canada_trade') }}
group by year
