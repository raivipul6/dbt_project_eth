select
t.date,
s.type as stablecoin_type,
{{ generic_conversion('t.value', 's.decimals') }} as total_usd_value

from {{ ref('stg_token_transfers')}} t 

left join {{ ref('stablecoins')}} s
on t.token_address = s.contract_address

where s.contract_address is not null

group by 
t.date,
s.type,
s.decimals
