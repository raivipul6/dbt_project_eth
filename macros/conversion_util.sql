{% macro generic_conversion(input,num) %}

sum({{ input }})/1e{{ num }}

{% endmacro %}


