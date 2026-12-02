-- ============================================================================
-- File: 10_validation.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS current_pdb, USER AS current_user FROM dual;

SELECT 'STG_RAW' AS table_name, COUNT(*) AS row_cnt FROM stg_dairy_production_raw
UNION ALL
SELECT 'STG_CLEAN', COUNT(*) FROM stg_dairy_production_clean
UNION ALL
SELECT 'FARMERS', COUNT(*) FROM farmers
UNION ALL
SELECT 'COOPERATIVES', COUNT(*) FROM cooperatives
UNION ALL
SELECT 'COWS', COUNT(*) FROM cows
UNION ALL
SELECT 'FEED_TYPES', COUNT(*) FROM feed_types
UNION ALL
SELECT 'FEED_RECORDS', COUNT(*) FROM feed_records
UNION ALL
SELECT 'MILK_PRODUCTION_RECORDS', COUNT(*) FROM milk_production_records
UNION ALL
SELECT 'MARKET_SUPPLY_RECORDS', COUNT(*) FROM market_supply_records;

SELECT COUNT(*) AS orphan_cows
FROM cows c
WHERE NOT EXISTS (SELECT 1 FROM farmers f WHERE f.farmer_id = c.farmer_id);

SELECT COUNT(*) AS orphan_milk_records
FROM milk_production_records m
WHERE NOT EXISTS (SELECT 1 FROM cows c WHERE c.cow_id = m.cow_id);

SELECT constraint_name, constraint_type, table_name, status, validated
FROM user_constraints
ORDER BY table_name, constraint_name;