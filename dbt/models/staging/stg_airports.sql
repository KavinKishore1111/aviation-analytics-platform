with source as (
    select * from {{ source('raw', 'airports') }}
),

renamed as (
    select
        bts_airport_id          as airport_id,
        iata_code,
        icao_code,
        airport_name,
        city,
        state,
        country,
        latitude,
        longitude
    from source
)

select * from renamed