{{ config(materialized='view') }}

select

    seller_id,

    cast(seller_zip_code_prefix as int)          as seller_zip_code_prefix,

    initcap(trim(seller_city))                   as seller_city,

    upper(trim(seller_state))                    as seller_state

from {{ source('bronze','sellers') }}