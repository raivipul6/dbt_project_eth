{% macro generic_conversion(input,num) %}

sum({{ input }}) / pow(10, {{ num }})

{% endmacro %}


