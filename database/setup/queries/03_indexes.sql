-- ============================================================================
-- File: 03_indexes.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

CREATE INDEX idx_cows_farmer_id ON cows (farmer_id) TABLESPACE dairy_idx;
CREATE INDEX idx_cows_breed ON cows (breed) TABLESPACE dairy_idx;

CREATE INDEX idx_feed_records_cow_id ON feed_records (cow_id) TABLESPACE dairy_idx;
CREATE INDEX idx_feed_records_feed_id ON feed_records (feed_id) TABLESPACE dairy_idx;
CREATE INDEX idx_feed_records_cow_date ON feed_records (cow_id, record_date) TABLESPACE dairy_idx;

CREATE INDEX idx_milk_production_cow_id ON milk_production_records (cow_id) TABLESPACE dairy_idx;
CREATE INDEX idx_milk_production_date ON milk_production_records (production_date) TABLESPACE dairy_idx;
CREATE UNIQUE INDEX uq_idx_milk_cow_upper_breed ON milk_production_records (cow_id, production_date) TABLESPACE dairy_idx;

CREATE INDEX idx_market_supply_farmer_id ON market_supply_records (farmer_id) TABLESPACE dairy_idx;
CREATE INDEX idx_market_supply_coop_id ON market_supply_records (coop_id) TABLESPACE dairy_idx;
CREATE INDEX idx_market_supply_farmer_date ON market_supply_records (farmer_id, supply_date) TABLESPACE dairy_idx;