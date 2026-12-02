-- ============================================================================
-- File: 05_staging_load.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

CREATE TABLE stg_dairy_production_raw (
    record_id                VARCHAR2(50),
    record_date              VARCHAR2(50),
    farmer_id                VARCHAR2(50),
    farmer_name              VARCHAR2(150),
    district                 VARCHAR2(100),
    sector                   VARCHAR2(100),
    cow_id                   VARCHAR2(50),
    cow_name                 VARCHAR2(100),
    breed                    VARCHAR2(100),
    age_years                VARCHAR2(50),
    parity                   VARCHAR2(50),
    feed_id                  VARCHAR2(50),
    feed_type                VARCHAR2(150),
    feed_consumed_kg         VARCHAR2(50),
    feed_cost_rwf            VARCHAR2(50),
    morning_yield_liters     VARCHAR2(50),
    evening_yield_liters     VARCHAR2(50),
    total_daily_yield_liters VARCHAR2(50),
    cooperative_mcc          VARCHAR2(150),
    milk_supplied_liters     VARCHAR2(50),
    unit_price_rwf           VARCHAR2(50),
    market_revenue_rwf       VARCHAR2(50),
    health_status_note       VARCHAR2(200)
) TABLESPACE dairy_data;

SELECT COUNT(*) AS staging_row_count FROM stg_dairy_production_raw;