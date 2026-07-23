{{ config(materialized='view') }}

select

    cast(geolocation_zip_code_prefix as int)        as zip_code_prefix,

    cast(geolocation_lat as double)                 as latitude,

    cast(geolocation_lng as double)                 as longitude,

    initcap(trim(geolocation_city))                 as city,

    upper(trim(geolocation_state))                  as state

from {{ source('bronze', 'geolocation') }}