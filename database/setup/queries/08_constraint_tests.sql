-- ============================================================================
-- File: 08_constraint_tests.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

-- Primary Key violation (ORA-00001)
INSERT INTO farmers (farmer_id, full_name, district, sector)
SELECT farmer_id, full_name, district, sector FROM farmers WHERE ROWNUM = 1;

-- Foreign Key violation (ORA-02291)
INSERT INTO cows (cow_id, farmer_id, cow_name, breed, age_years, parity, daily_target_liters)
VALUES ('COW-999', 'FRM-NONEXISTENT', 'TestCow', 'Friesian', 4, 1, 15.00);

-- Unique constraint violation (ORA-00001)
INSERT INTO feed_types (feed_id, feed_name, category, cost_per_kg_rwf)
SELECT 'FD-999', feed_name, category, cost_per_kg_rwf FROM feed_types WHERE ROWNUM = 1;

-- Check constraint violation (ORA-02290)
INSERT INTO cows (cow_id, farmer_id, cow_name, breed, age_years, parity, daily_target_liters)
SELECT 'COW-998', farmer_id, 'BadAgeCow', 'Friesian', 50, 1, 15.00 FROM farmers WHERE ROWNUM = 1;

-- NOT NULL violation (ORA-01400)
INSERT INTO farmers (farmer_id, full_name, district, sector)
VALUES ('FRM-999', NULL, 'Kigali', 'Gasabo');