with flights as (
    select * from {{ ref('stg_flights') }}
),

airports as (
    select * from {{ ref('stg_airports') }}
),

joined as (
    select
        f.flight_id,
        f.flight_date,
        f.airline_code,
        f.origin_airport_id,
        f.origin_iata,
        f.dest_iata,
        
        -- Airport details
        a.city as origin_city,
        a.state as origin_state,
        a.latitude as origin_lat,
        a.longitude as origin_lon,

        f.crs_dep_hour,
        f.dep_delay_min,
        f.arr_delay_min,
        f.is_dep_delayed_15,
        f.is_arr_delayed_15,
        f.cancelled,
        f.diverted,
        f.cancellation_code,
        f.carrier_delay,
        f.weather_delay,
        f.nas_delay,
        f.security_delay,
        f.late_aircraft_delay

    from flights f
    left join airports a
        on f.origin_airport_id = a.airport_id
)

select * from joined