{{ config(materialized='table') }}

select
    id_peca,
    nome_peca,
    categoria,
    preco,
    dt_carga
from {{ ref('peca') }}
