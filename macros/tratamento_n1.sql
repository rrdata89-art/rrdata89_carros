{% macro tratamento_n1(coluna) -%}
    upper(nullif(trim({{ coluna }}), ''))
{%- endmacro %}
