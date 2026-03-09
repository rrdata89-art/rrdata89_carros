{{ config(materialized='table') }}

select
    v.id_venda,
    v.data_venda,
    ve.id_veiculo,
    ve.chassi,
    m.nome_modelo,
    mo.nome_montadora,
    p.nome_peca,
    p.categoria,
    v.quantidade,
    v.valor_venda,
    (v.quantidade * v.valor_venda) as valor_total,
    current_timestamp() as dt_carga
from {{ ref('venda') }} v
left join {{ ref('veiculo') }} ve
    on v.id_veiculo = ve.id_veiculo
left join {{ ref('modelo') }} m
    on ve.id_modelo = m.id_modelo
left join {{ ref('montadora') }} mo
    on m.id_montadora = mo.id_montadora
left join {{ ref('peca') }} p
    on v.id_peca = p.id_peca
