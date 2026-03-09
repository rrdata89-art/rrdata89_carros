{{ config(materialized='table') }}

select
    v.id_veiculo,
    v.chassi,
    v.motorizacao,
    v.transmissao,
    v.ano,
    m.id_modelo,
    m.nome_modelo,
    mo.id_montadora,
    mo.nome_montadora,
    mo.pais_origem,
    current_timestamp() as dt_carga
from {{ ref('veiculo') }} v
left join {{ ref('modelo') }} m
    on v.id_modelo = m.id_modelo
left join {{ ref('montadora') }} mo
    on m.id_montadora = mo.id_montadora
