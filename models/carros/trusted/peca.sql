{{ config(materialized='table') }}

with src as (

    select
        id_peca,
        nome_peca,
        categoria,
        preco
    from {{ source('raw','peca') }}

)

select
    safe_cast(nullif(trim(id_peca), '') as int64) as id_peca,
    initcap(lower(nullif(trim(nome_peca), ''))) as nome_peca,
    {{ tratamento_n1('categoria') }} as categoria,
    safe_cast(replace(nullif(trim(preco), ''), ',', '.') as numeric) as preco,
    current_timestamp() as dt_carga
from src
where safe_cast(nullif(trim(id_peca), '') as int64) is not null
