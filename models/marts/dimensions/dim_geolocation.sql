{{ config(materialized='table') }}

select distinct

    zip_code_prefix,

    city,

    state

from {{ ref('stg_geolocation') }}