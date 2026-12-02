-- ============================================================================
-- File: 06_clean.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

CREATE TABLE stg_dairy_production_clean (
    record_id                VARCHAR2(30),
    record_date              DATE,
    farmer_id                VARCHAR2(15),
    farmer_name              VARCHAR2(100),
    district                 VARCHAR2(50),
    sector                   VARCHAR2(50),
    cow_id                   VARCHAR2(15),
    cow_name                 VARCHAR2(60),
    breed                    VARCHAR2(50),
    age_years                NUMBER(3),
    parity                   NUMBER(2),
    feed_id                  VARCHAR2(15),
    feed_type                VARCHAR2(100),
    feed_consumed_kg         NUMBER(6,2),
    feed_cost_rwf            NUMBER(12,2),
    morning_yield_liters     NUMBER(6,2),
    evening_yield_liters     NUMBER(6,2),
    total_daily_yield_liters NUMBER(6,2),
    cooperative_mcc          VARCHAR2(120),
    milk_supplied_liters     NUMBER(8,2),
    unit_price_rwf           NUMBER(10,2),
    market_revenue_rwf       NUMBER(12,2),
    health_status_note       VARCHAR2(200)
) TABLESPACE dairy_data;

INSERT INTO stg_dairy_production_clean
SELECT DISTINCT
    TRIM(record_id),
    TO_DATE(TRIM(record_date), 'YYYY-MM-DD'),
    UPPER(TRIM(farmer_id)),
    TRIM(farmer_name),
    INITCAP(TRIM(district)),
    INITCAP(TRIM(sector)),
    UPPER(TRIM(cow_id)),
    TRIM(cow_name),
    CASE UPPER(TRIM(breed))
        WHEN 'FRIESIAN' THEN 'Friesian'
        WHEN 'JERSEY' THEN 'Jersey'
        WHEN 'AYRSHIRE' THEN 'Ayrshire'
        ELSE TRIM(breed)
    END,
    TO_NUMBER(TRIM(age_years)),
    TO_NUMBER(TRIM(parity)),
    UPPER(TRIM(feed_id)),
    TRIM(feed_type),
    ROUND(TO_NUMBER(TRIM(feed_consumed_kg)), 2),
    ROUND(TO_NUMBER(TRIM(feed_cost_rwf)), 2),
    ROUND(TO_NUMBER(TRIM(morning_yield_liters)), 2),
    ROUND(TO_NUMBER(TRIM(evening_yield_liters)), 2),
    ROUND(TO_NUMBER(TRIM(total_daily_yield_liters)), 2),
    TRIM(cooperative_mcc),
    ROUND(TO_NUMBER(TRIM(milk_supplied_liters)), 2),
    ROUND(TO_NUMBER(TRIM(unit_price_rwf)), 2),
    ROUND(TO_NUMBER(TRIM(market_revenue_rwf)), 2),
    TRIM(health_status_note)
FROM stg_dairy_production_raw
WHERE record_id IS NOT NULL;

COMMIT;

SELECT
    (SELECT COUNT(*) FROM stg_dairy_production_raw)   AS raw_count,
    (SELECT COUNT(*) FROM stg_dairy_production_clean) AS clean_count
FROM dual;