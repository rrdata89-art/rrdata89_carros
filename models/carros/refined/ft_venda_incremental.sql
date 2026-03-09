{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='id_venda'
) }}

select
    v.id_venda,
    v.id_veiculo,
    v.id_peca,
    v.quantidade,
    v.valor_venda,
    v.data_venda,
    current_timestamp() as dt_processamento

from {{ ref('venda') }} v

{% if is_incremental() %}

where v.data_venda >= (
    select max(data_venda)
    from {{ this }}
)

{% endif %}