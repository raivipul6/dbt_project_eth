{% macro test_macro() %}

{% set query %}

select distinct token_address from {{ ref('stg_token_transfers') }} limit 10

{% endset %}

{% if execute %}
    
{% set results = run_query(query) %}

{% set results_list = results.columns[0].values() %}

{% else %}

    {% set results_list = [] %}
{% endif %}

{% set sql = [] %}

{% for i in results_list %}

{% do sql.append("'" + i + "'") %}

{% endfor %}

{# {% if execute %}
    {% set results_list = results.columns[0].values() %}
    {% do log(results_list, info=True) %}
{% endif %} #} 

{% set sql1 = "(" + sql | join(',') + ")" %}

{# {{ log(sql1, info=True) }} #}

{{ return(results_list) }}

{% endmacro %}

