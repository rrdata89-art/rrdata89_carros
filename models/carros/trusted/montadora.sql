{{ config(materialized='table') }}

with src as (

    select
        id_montadora,
        nome_montadora,
        pais_origem
    from {{ source('raw','montadora') }}

)

select
    safe_cast(nullif(trim(id_montadora), '') as int64) as id_montadora,
    {{ tratamento_n1('nome_montadora') }} as nome_montadora,
    initcap(lower(nullif(trim(pais_origem), ''))) as pais_origem,
    current_timestamp() as dt_carga
from src
where safe_cast(nullif(trim(id_montadora), '') as int64) is not null
