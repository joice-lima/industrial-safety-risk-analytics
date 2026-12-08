SELECT 
    country,
    plant_local,
    COUNT(*) AS total_incidents,
    SUM(CASE WHEN actual_severity IN ('IV', 'V', 'VI') THEN 1 ELSE 0 END) AS severe_incidents,
    SUM(estimated_absence_days) AS total_absence_days,
    SUM(estimated_financial_cost_usd) AS total_cost_usd,
    ROUND(AVG(estimated_financial_cost_usd), 2) AS avg_cost_per_incident
FROM clean_safety_incidents
GROUP BY country, plant_local
ORDER BY total_cost_usd DESC;