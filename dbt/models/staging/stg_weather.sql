with source as (
    select * from {{ source('raw', 'weather') }}
),

renamed as (
    select
        airport_id,
        weather_hour,
        temperature_c,
        precipitation_mm,
        wind_speed_kmh,
        relative_humidity_pct
    from source
)

select * from renamed