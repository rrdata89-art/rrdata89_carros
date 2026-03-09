{% macro cast_safe(value, sql_type) -%}
{#
  Generic safe cast macro.
  - For BigQuery uses SAFE_CAST
  - For other adapters falls back to CAST
  Usage: {{ cast_safe('col_name', 'INT64') }}
#}
{% if target.type == 'bigquery' %}
SAFE_CAST({{ value }} AS {{ sql_type }})
{% else %}
CAST({{ value }} AS {{ sql_type }})
{% endif %}

{%- endmacro %}

{% macro normalize_string(column_name, mode='upper') -%}
{#
  Normalize string: trims and applies casing.
  mode: 'upper' | 'lower' | 'initcap'
  Usage: {{ normalize_string('nome_peca', 'initcap') }}
#}
{% set col = column_name %}
{% if mode in ['upper','UPPER'] %}
UPPER(TRIM({{ col }}))
{% elif mode in ['lower','LOWER'] %}
LOWER(TRIM({{ col }}))
{% else %}
INITCAP(TRIM({{ col }}))
{% endif %}

{%- endmacro %}
