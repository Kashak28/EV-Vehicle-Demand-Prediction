USE ev_demand_db;

SELECT
    STR_TO_DATE(date_text, '%M %d %Y') AS reporting_date,
    SUM(ev_total) AS total_ev,
    SUM(battery_electric_vehicles) AS total_bev,
    SUM(plug_in_hybrid_electric_vehicles) AS total_phev
FROM ev_sales_raw
GROUP BY reporting_date
ORDER BY reporting_date;

WITH parsed_data AS (
    SELECT
        STR_TO_DATE(date_text, '%M %d %Y') AS report_date,
        ev_total
    FROM ev_sales_raw
),

latest_dates AS (
    SELECT
        YEAR(report_date) AS report_year,
        MAX(report_date) AS latest_date
    FROM parsed_data
    GROUP BY YEAR(report_date)
),

annual_ev AS (
    SELECT
        YEAR(p.report_date) AS report_year,
        SUM(p.ev_total) AS total_ev
    FROM parsed_data p
    JOIN latest_dates l
        ON p.report_date = l.latest_date
    GROUP BY YEAR(p.report_date)
),

growth AS (
    SELECT
        report_year,
        total_ev,
        LAG(total_ev) OVER (
            ORDER BY report_year
        ) AS previous_year_ev
    FROM annual_ev
)

SELECT
    report_year,
    total_ev,
    previous_year_ev,
    ROUND(
        (total_ev - previous_year_ev) * 100.0
        / NULLIF(previous_year_ev, 0), 2
    ) AS yoy_growth_percentage
FROM growth
ORDER BY report_year;

WITH parsed_data AS (
    SELECT
        STR_TO_DATE(date_text, '%M %d %Y') AS report_date,
        county,
        state,
        ev_total,
        total_vehicles
    FROM ev_sales_raw
),

latest_date AS (
    SELECT MAX(report_date) AS max_date
    FROM parsed_data
)

SELECT
    p.county,
    p.state,
    SUM(p.ev_total) AS total_ev,
    SUM(p.total_vehicles) AS total_vehicles,
    ROUND(
        SUM(p.ev_total) * 100.0 /
        NULLIF(SUM(p.total_vehicles), 0), 2
    ) AS ev_adoption_percentage

FROM parsed_data p
JOIN latest_date l
    ON p.report_date = l.max_date

GROUP BY p.county, p.state
ORDER BY total_ev DESC
LIMIT 10;