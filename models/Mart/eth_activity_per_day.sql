{{config(alias='eth_activity_per_day1')}}

select
date,
transaction_category,
count(*) as tx_count,
{{ generic_conversion('value', '18') }} as sum_eth_value

from {{ ref('transactions_enriched') }}

group by 
date,
transaction_category

