{{ config(materialized='table') }}

with src as (

    select
        id_veiculo,
        id_modelo,
        chassi,
        motorizacao,
        transmissao,
        ano
    from {{ source('raw','veiculo') }}

)

select
    safe_cast(nullif(trim(id_veiculo), '') as int64) as id_veiculo,
    safe_cast(nullif(trim(id_modelo), '') as int64) as id_modelo,
    {{ tratamento_n1('chassi') }} as chassi,
    {{ tratamento_n1('motorizacao') }} as motorizacao,
    {{ tratamento_n1('transmissao') }} as transmissao,
    safe_cast(nullif(trim(ano), '') as int64) as ano,
    current_timestamp() as dt_carga
from src
where safe_cast(nullif(trim(id_veiculo), '') as int64) is not null
