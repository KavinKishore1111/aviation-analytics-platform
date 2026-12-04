with flights as (
    select * from {{ ref('int_flight_weather') }}
)

select
    flight_id,
    flight_date,
    airline_code,
    origin_airport_id,
    dest_iata,
    
    -- Flight metrics
    dep_delay_min,
    arr_delay_min,
    is_dep_delayed_15,
    is_arr_delayed_15,
    cancelled,
    diverted,
    cancellation_code,
    
    -- Delay causes (nullable, only populated if arr_del15 is true)
    carrier_delay,
    weather_delay,
    nas_delay,
    security_delay,
    late_aircraft_delay,
    
    -- Weather context (nullable, from Open-Meteo)
    temperature_c,
    precipitation_mm,
    wind_speed_kmh,
    relative_humidity_pct

from flights