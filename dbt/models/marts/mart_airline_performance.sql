with flights as (
    select * from {{ ref('fact_flights') }}
)

select
    airline_code,
    count(*) as total_flights,
    
    sum(case when is_arr_delayed_15 = false and cancelled = false then 1 else 0 end) as on_time_flights,
    round(
        (sum(case when is_arr_delayed_15 = false and cancelled = false then 1.0 else 0.0 end) / count(*)) * 100, 
        2
    ) as on_time_percentage,
    
    sum(case when cancelled = true then 1 else 0 end) as cancelled_flights,
    round(
        (sum(case when cancelled = true then 1.0 else 0.0 end) / count(*)) * 100, 
        2
    ) as cancellation_rate,
    
    round(avg(case when cancelled = false then arr_delay_min end), 2) as avg_arr_delay_min

from flights
group by airline_code
order by on_time_percentage desc