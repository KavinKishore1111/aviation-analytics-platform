-- Business Question: How does modeled weather (precipitation) correlate with flight delays?
-- Caveat: This is correlational, not causal. Weather is from ERA5 grid data.

SELECT
    CASE
        WHEN precipitation_mm = 0 THEN 'No Rain'
        WHEN precipitation_mm > 0 AND precipitation_mm <= 2 THEN 'Light Rain (0-2mm)'
        WHEN precipitation_mm > 2 AND precipitation_mm <= 10 THEN 'Moderate Rain (2-10mm)'
        ELSE 'Heavy Rain (10mm+)'
    END AS rain_category,
    COUNT(*) AS total_flights,
    ROUND(AVG(dep_delay_min), 2) AS avg_dep_delay_min,
    ROUND(AVG(CASE WHEN is_dep_delayed_15 = true THEN 1.0 ELSE 0.0 END) * 100, 2) AS percent_delayed
FROM staging_marts.fact_flights
WHERE cancelled = false
GROUP BY 1
ORDER BY avg_dep_delay_min DESC;