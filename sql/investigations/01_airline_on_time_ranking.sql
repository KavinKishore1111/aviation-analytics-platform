-- Business Question: Which airlines have the highest on-time performance?
-- On-time is defined as arriving less than 15 minutes late (ARR_DEL15 = false).
-- Cancelled flights are excluded from the on-time calculation denominator.

SELECT
    airline_code,
    total_flights,
    on_time_flights,
    on_time_percentage,
    cancellation_rate,
    avg_arr_delay_min,
    RANK() OVER (ORDER BY on_time_percentage DESC) AS on_time_rank
FROM staging_marts.mart_airline_performance
ORDER BY on_time_percentage DESC;