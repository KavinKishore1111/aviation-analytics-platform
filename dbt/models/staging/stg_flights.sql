with source as (
    select * from {{ source('raw', 'flights') }}
),

renamed as (
    select
        flight_id,
        flight_date,
        reporting_airline       as airline_code,
        flight_number,
        
        origin_airport_id,
        origin_iata,
        dest_airport_id,
        dest_iata,
        
        cast(substring(crs_dep_time, 1, 2) as integer) as crs_dep_hour,
        
        dep_delay               as dep_delay_min,
        arr_delay               as arr_delay_min,
        dep_del15               as is_dep_delayed_15,
        arr_del15               as is_arr_delayed_15,
        
        cancelled,
        diverted,
        cancellation_code,
        
        carrier_delay,
        weather_delay,
        nas_delay,
        security_delay,
        late_aircraft_delay,
        
        distance,
        crs_elapsed_time

    from source
)

select * from renamed