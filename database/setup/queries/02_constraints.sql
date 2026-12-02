-- ============================================================================
-- File: 02_constraints.sql
-- Student: HIRWA Langton | ID: 20252SEN087 | Group: A | Project: DairyMonitor
-- ============================================================================

ALTER TABLE farmers ADD CONSTRAINT pk_farmers PRIMARY KEY (farmer_id);

ALTER TABLE cooperatives ADD CONSTRAINT pk_cooperatives PRIMARY KEY (coop_id);
ALTER TABLE cooperatives ADD CONSTRAINT uq_cooperatives_coop_name UNIQUE (coop_name);
ALTER TABLE cooperatives ADD CONSTRAINT ck_cooperatives_unit_price_rwf CHECK (unit_price_rwf > 0);

ALTER TABLE cows ADD CONSTRAINT pk_cows PRIMARY KEY (cow_id);
ALTER TABLE cows ADD CONSTRAINT fk_cows_farmer FOREIGN KEY (farmer_id) REFERENCES farmers (farmer_id) ON DELETE CASCADE;
ALTER TABLE cows ADD CONSTRAINT ck_cows_age_years CHECK (age_years BETWEEN 1 AND 25);
ALTER TABLE cows ADD CONSTRAINT ck_cows_parity CHECK (parity >= 0);
ALTER TABLE cows ADD CONSTRAINT ck_cows_daily_target_liters CHECK (daily_target_liters > 0);
ALTER TABLE cows ADD CONSTRAINT ck_cows_health_status CHECK (health_status IN ('ACTIVE', 'ALERT', 'TREATMENT', 'DRY'));

ALTER TABLE feed_types ADD CONSTRAINT pk_feed_types PRIMARY KEY (feed_id);
ALTER TABLE feed_types ADD CONSTRAINT uq_feed_types_feed_name UNIQUE (feed_name);
ALTER TABLE feed_types ADD CONSTRAINT ck_feed_types_cost_per_kg_rwf CHECK (cost_per_kg_rwf > 0);

ALTER TABLE feed_records ADD CONSTRAINT pk_feed_records PRIMARY KEY (feed_record_id);
ALTER TABLE feed_records ADD CONSTRAINT fk_feed_records_cow FOREIGN KEY (cow_id) REFERENCES cows (cow_id) ON DELETE CASCADE;
ALTER TABLE feed_records ADD CONSTRAINT fk_feed_records_feed FOREIGN KEY (feed_id) REFERENCES feed_types (feed_id);
ALTER TABLE feed_records ADD CONSTRAINT ck_feed_records_quantity_kg CHECK (quantity_kg > 0);
ALTER TABLE feed_records ADD CONSTRAINT ck_feed_records_total_cost_rwf CHECK (total_cost_rwf >= 0);

ALTER TABLE milk_production_records ADD CONSTRAINT pk_milk_production_records PRIMARY KEY (milk_record_id);
ALTER TABLE milk_production_records ADD CONSTRAINT fk_milk_production_cow FOREIGN KEY (cow_id) REFERENCES cows (cow_id) ON DELETE CASCADE;
ALTER TABLE milk_production_records ADD CONSTRAINT uq_milk_production_cow_date UNIQUE (cow_id, production_date);
ALTER TABLE milk_production_records ADD CONSTRAINT ck_milk_production_morning_yield_l CHECK (morning_yield_l >= 0);
ALTER TABLE milk_production_records ADD CONSTRAINT ck_milk_production_evening_yield_l CHECK (evening_yield_l >= 0);
ALTER TABLE milk_production_records ADD CONSTRAINT ck_milk_production_total_daily_yield_l CHECK (total_daily_yield_l >= 0);

ALTER TABLE market_supply_records ADD CONSTRAINT pk_market_supply_records PRIMARY KEY (supply_id);
ALTER TABLE market_supply_records ADD CONSTRAINT fk_market_supply_farmer FOREIGN KEY (farmer_id) REFERENCES farmers (farmer_id);
ALTER TABLE market_supply_records ADD CONSTRAINT fk_market_supply_coop FOREIGN KEY (coop_id) REFERENCES cooperatives (coop_id) ON DELETE SET NULL;
ALTER TABLE market_supply_records ADD CONSTRAINT ck_market_supply_milk_supplied_l CHECK (milk_supplied_l > 0);
ALTER TABLE market_supply_records ADD CONSTRAINT ck_market_supply_unit_price_rwf CHECK (unit_price_rwf > 0);
ALTER TABLE market_supply_records ADD CONSTRAINT ck_market_supply_total_revenue_rwf CHECK (total_revenue_rwf >= 0);