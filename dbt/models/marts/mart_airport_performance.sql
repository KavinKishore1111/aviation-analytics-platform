with flights as (
    select * from {{ ref('fact_flights') }}
),

airports as (
    select * from {{ ref('dim_airports') }}
)

select
    a.airport_id,
    a.iata_code,
    a.city,
    a.state,
    count(f.flight_id) as total_departures,
    
    round(avg(case when f.cancelled = false then f.dep_delay_min end), 2) as avg_dep_delay_min,
    sum(case when f.is_dep_delayed_15 = true then 1 else 0 end) as delayed_departures,
    sum(case when f.cancelled = true then 1 else 0 end) as cancelled_departures,
    
    round(avg(f.temperature_c), 2) as avg_temp_c,
    round(avg(f.precipitation_mm), 2) as avg_precip_mm

from airports a
left join flights f
    on a.airport_id = f.origin_airport_id
group by 
    a.airport_id, 
    a.iata_code, 
    a.city, 
    a.state
order by avg_dep_delay_min desc nulls last