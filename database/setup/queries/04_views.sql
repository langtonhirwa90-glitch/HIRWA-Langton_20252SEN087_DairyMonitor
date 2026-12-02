-- ============================================================================
-- File: 04_views.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

CREATE OR REPLACE VIEW vw_daily_cow_performance AS
SELECT
    m.milk_record_id,
    m.production_date,
    c.cow_id,
    c.cow_name,
    c.breed,
    f.farmer_id,
    f.full_name AS farmer_name,
    f.district,
    m.morning_yield_l,
    m.evening_yield_l,
    m.total_daily_yield_l,
    c.daily_target_liters,
    ROUND(m.total_daily_yield_l - c.daily_target_liters, 2) AS variance_from_target_l,
    CASE
        WHEN m.total_daily_yield_l >= c.daily_target_liters THEN 'ON_TARGET'
        ELSE 'BELOW_TARGET'
    END AS yield_status
FROM milk_production_records m
JOIN cows c ON m.cow_id = c.cow_id
JOIN farmers f ON c.farmer_id = f.farmer_id;

CREATE OR REPLACE VIEW vw_daily_district_summary AS
SELECT
    f.district,
    m.production_date,
    COUNT(DISTINCT c.cow_id) AS cows_milked,
    SUM(m.morning_yield_l) AS total_morning_l,
    SUM(m.evening_yield_l) AS total_evening_l,
    SUM(m.total_daily_yield_l) AS total_yield_l,
    ROUND(AVG(m.total_daily_yield_l), 2) AS avg_yield_per_cow_l
FROM milk_production_records m
JOIN cows c ON m.cow_id = c.cow_id
JOIN farmers f ON c.farmer_id = f.farmer_id
GROUP BY f.district, m.production_date;

CREATE OR REPLACE VIEW vw_active_cows_readonly AS
SELECT
    cow_id,
    farmer_id,
    cow_name,
    breed,
    age_years,
    parity,
    daily_target_liters,
    health_status
FROM cows
WHERE health_status = 'ACTIVE'
WITH READ ONLY;