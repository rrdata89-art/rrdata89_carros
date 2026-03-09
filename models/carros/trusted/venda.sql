{{ config(materialized='table') }}

with src as (

    select
        id_venda,
        id_veiculo,
        id_peca,
        quantidade,
        valor_venda,
        data_venda
    from {{ source('raw','venda') }}

)

select
    safe_cast(nullif(trim(id_venda), '') as int64) as id_venda,
    safe_cast(nullif(trim(id_veiculo), '') as int64) as id_veiculo,
    safe_cast(nullif(trim(id_peca), '') as int64) as id_peca,
    safe_cast(replace(nullif(trim(quantidade), ''), ',', '.') as numeric) as quantidade,
    safe_cast(replace(nullif(trim(valor_venda), ''), ',', '.') as numeric) as valor_venda,
    coalesce(
        safe_cast(nullif(trim(data_venda), '') as timestamp),
        safe.parse_timestamp('%Y-%m-%d %H:%M:%S', nullif(trim(data_venda), '')),
        safe.parse_timestamp('%d/%m/%Y %H:%M:%S', nullif(trim(data_venda), '')),
        safe.parse_timestamp('%Y%m%d%H%M%S', nullif(trim(data_venda), ''))
    ) as data_venda,
    current_timestamp() as dt_carga
from src
where safe_cast(nullif(trim(id_venda), '') as int64) is not null
