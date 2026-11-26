-- ============================================================================
-- Student Name : HIRWA Langton
-- Student ID   : 20252SEN087
-- Group        : Group I
-- Project Name : DairyMonitor (do Ur work)
-- Script       : 05_verify.sql - Verification Queries for Phase III Submission
-- ============================================================================

SET LINESIZE 150
SET PAGESIZE 50

-- 1. Confirm PDB exists, is open (READ WRITE), and saved state is preserved
ALTER SESSION SET CONTAINER = CDB$ROOT;
SELECT name, open_mode, restricted
FROM v$pdbs
WHERE name = 'I_20252SEN087_LANGTON_DAIRY_DB';

SELECT con_name, instance_name, state
FROM dba_pdb_saved_states
WHERE con_name = 'I_20252SEN087_LANGTON_DAIRY_DB';

-- 2. Confirm archive log mode of the CDB
SELECT name AS cdb_name, log_mode
FROM v$database;

-- Switch into the PDB for user and tablespace verification
ALTER SESSION SET CONTAINER = i_20252sen087_langton_dairy_db;

-- 3. Confirm admin user's default and temporary tablespaces + quotas
SELECT username, default_tablespace, temporary_tablespace, account_status
FROM dba_users
WHERE username = 'LANGTON_ADMIN';

SELECT tablespace_name, max_bytes
FROM dba_ts_quotas
WHERE username = 'LANGTON_ADMIN';

-- 4. Confirm permanent and temporary tablespace sizes, autoextend, and max size
SELECT
  tablespace_name,
  file_name,
  ROUND(bytes / 1024 / 1024, 2) AS size_mb,
  autoextensible,
  ROUND((increment_by * (SELECT value FROM v$parameter WHERE name = 'db_block_size')) / 1024 / 1024, 2) AS next_mb,
  ROUND(maxbytes / 1024 / 1024, 2) AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('DAIRY_DATA', 'DAIRY_IDX')
UNION ALL
SELECT
  tablespace_name,
  file_name,
  ROUND(bytes / 1024 / 1024, 2) AS size_mb,
  autoextensible,
  ROUND((increment_by * (SELECT value FROM v$parameter WHERE name = 'db_block_size')) / 1024 / 1024, 2) AS next_mb,
  ROUND(maxbytes / 1024 / 1024, 2) AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'DAIRY_TEMP';