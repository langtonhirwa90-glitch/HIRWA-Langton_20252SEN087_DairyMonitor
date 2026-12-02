-- ============================================================================
-- File: 07_load_tables.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

INSERT INTO farmers (farmer_id, full_name, district, sector)
SELECT DISTINCT farmer_id, farmer_name, district, sector
FROM stg_dairy_production_clean;

INSERT INTO cooperatives (coop_id, coop_name, district, unit_price_rwf)
SELECT
    'COOP-' || LPAD(ROW_NUMBER() OVER (ORDER BY cooperative_mcc), 3, '0'),
    cooperative_mcc,
    MIN(district),
    MAX(unit_price_rwf)
FROM (
    SELECT DISTINCT cooperative_mcc, district, unit_price_rwf
    FROM stg_dairy_production_clean
)
GROUP BY cooperative_mcc;

INSERT INTO cows (cow_id, farmer_id, cow_name, breed, age_years, parity, daily_target_liters, health_status)
SELECT
    cow_id,
    MAX(farmer_id),
    MAX(cow_name),
    MAX(breed),
    MAX(age_years),
    MAX(parity),
    ROUND(AVG(total_daily_yield_liters) * 0.95, 2),
    CASE
        WHEN MAX(CASE WHEN LOWER(health_status_note) LIKE '%alert%' THEN 1 ELSE 0 END) = 1 THEN 'ALERT'
        ELSE 'ACTIVE'
    END
FROM stg_dairy_production_clean
GROUP BY cow_id;

INSERT INTO feed_types (feed_id, feed_name, category, cost_per_kg_rwf)
SELECT
    feed_id,
    MAX(feed_type),
    'DAIRY_RATION',
    ROUND(AVG(feed_cost_rwf / NULLIF(feed_consumed_kg, 0)), 2)
FROM stg_dairy_production_clean
GROUP BY feed_id;

INSERT INTO feed_records (cow_id, feed_id, record_date, quantity_kg, total_cost_rwf)
SELECT
    cow_id,
    feed_id,
    record_date,
    feed_consumed_kg,
    feed_cost_rwf
FROM stg_dairy_production_clean;

INSERT INTO milk_production_records (cow_id, production_date, morning_yield_l, evening_yield_l, total_daily_yield_l)
SELECT
    cow_id,
    record_date,
    morning_yield_liters,
    evening_yield_liters,
    total_daily_yield_liters
FROM stg_dairy_production_clean;

INSERT INTO market_supply_records (farmer_id, coop_id, supply_date, milk_supplied_l, unit_price_rwf, total_revenue_rwf)
SELECT
    s.farmer_id,
    c.coop_id,
    s.record_date,
    s.milk_supplied_liters,
    s.unit_price_rwf,
    s.market_revenue_rwf
FROM stg_dairy_production_clean s
JOIN cooperatives c ON s.cooperative_mcc = c.coop_name;

COMMIT;