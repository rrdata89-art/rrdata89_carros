{{ config(materialized='table') }}

with src as (

    select
        id_modelo,
        id_montadora,
        nome_modelo,
        tipo_modelo
    from {{ source('raw','modelo') }}

)

select
    safe_cast(nullif(trim(id_modelo), '') as int64) as id_modelo,
    safe_cast(nullif(trim(id_montadora), '') as int64) as id_montadora,
    {{ tratamento_n1('nome_modelo') }} as nome_modelo,
    {{ tratamento_n1('tipo_modelo') }} as tipo_modelo,
    current_timestamp() as dt_carga
from src
where safe_cast(nullif(trim(id_modelo), '') as int64) is not null
