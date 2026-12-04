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
        -- Join on airport AND the exact hour
        on f.origin_airport_id = w.airport_id 
        and f.flight_date = cast(w.weather_hour as date)
        and f.crs_dep_hour = extract(hour from w.weather_hour)
)

select * from joined