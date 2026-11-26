USE ev_demand_db;

SELECT
    COUNT(*) AS total_records,
    SUM(ev_total) AS total_ev,
    SUM(battery_electric_vehicles) AS total_bev,
    SUM(plug_in_hybrid_electric_vehicles) AS total_phev
FROM ev_sales_raw;
SELECT
    STR_TO_DATE(date_text, '%M %d %Y') AS reporting_date,
    SUM(ev_total) AS total_ev
FROM ev_sales_raw
GROUP BY reporting_date
ORDER BY reporting_date;
SELECT
    county,
    state,
    SUM(ev_total) AS total_ev
FROM ev_sales_raw
GROUP BY county, state
ORDER BY total_ev DESC
LIMIT 10;