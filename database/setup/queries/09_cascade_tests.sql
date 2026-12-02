-- ============================================================================
-- File: 09_cascade_tests.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

-- Test ON DELETE CASCADE (deleting a cow cascades to its milk_production_records)
SAVEPOINT sp_cascade_test;
DELETE FROM cows WHERE cow_id = 'COW-101';
SELECT COUNT(*) AS remaining_milk_rows_cow101
FROM milk_production_records WHERE cow_id = 'COW-101';
ROLLBACK TO sp_cascade_test;

-- Test ON DELETE SET NULL (deleting a cooperative sets coop_id to NULL in market_supply_records)
SAVEPOINT sp_set_null_test;
DELETE FROM cooperatives WHERE coop_id = 'COOP-001';
SELECT COUNT(*) AS null_coop_supply_rows
FROM market_supply_records WHERE coop_id IS NULL;
ROLLBACK TO sp_set_null_test;

-- Test NO ACTION (deleting a farmer referenced in market_supply_records fails with ORA-02292)
SAVEPOINT sp_no_action_test;
DELETE FROM farmers WHERE farmer_id = 'FRM-001';
ROLLBACK TO sp_no_action_test;