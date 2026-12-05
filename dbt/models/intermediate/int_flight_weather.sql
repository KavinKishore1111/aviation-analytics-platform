with flights as (
    select * from {{ ref('int_flight_airport') }}
),

weather as (
    select * from {{ ref('stg_weather') }}
),

joined as (
    select
        f.*,
        w.temperature_c,
        w.precipitation_mm,
        w.wind_speed_kmh,
        w.relative_humidity_pct

    from flights f
    left join weather w
        on f.origin_airport_id = w.airport_id 
        and cast(w.weather_hour as timestamp) = cast(f.flight_date + (f.crs_dep_hour * interval '1 hour') as timestamp)
)

select * from joined