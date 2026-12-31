select
t.date,
t.token_address,
s.type as stablecoin_type,
s.symbol as stablecoin_symbol,
{{ generic_conversion('t.value', 's.decimals') }} as total_usd_value

from {{ ref('stg_token_transfers') }} t

left join {{ ref('stablecoins') }} s 

on lower(t.token_address) = lower(s.contract_address)

where s.contract_address is not null

group by 
t.date,
t.token_address,
s.type,
s.symbol,
s.decimals

