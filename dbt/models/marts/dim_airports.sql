with airports as (
    select * from {{ ref('stg_airports') }}
)

select
    airport_id,
    iata_code,
    icao_code,
    airport_name,
    city,
    state,
    country,
    latitude,
    longitude
from airports