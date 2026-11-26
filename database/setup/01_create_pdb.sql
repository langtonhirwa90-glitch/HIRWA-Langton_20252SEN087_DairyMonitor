-- ============================================================================
-- Student Name : HIRWA Langton
-- Student ID   : 20252SEN087
-- Group        : Group I
-- Project Name : DairyMonitor (do Ur work)
-- Script       : 01_create_pdb.sql - Create and Open Pluggable Database (PDB)
-- ============================================================================

-- Connect to the root container (CDB$ROOT) as SYSDBA before running
ALTER SESSION SET CONTAINER = CDB$ROOT;

-- Create the PDB (30 characters max: i_20252sen087_langton_dairy_db)
CREATE PLUGGABLE DATABASE i_20252sen087_langton_dairy_db
  ADMIN USER pdb_init_admin IDENTIFIED BY langton
  ROLES = (DBA)
  FILE_NAME_CONVERT = (
    '/opt/oracle/oradata/XE/pdbseed/',
    '/opt/oracle/oradata/XE/i_20252sen087_langton_dairy_db/'
  );

-- Open the newly created PDB in READ WRITE mode
ALTER PLUGGABLE DATABASE i_20252sen087_langton_dairy_db OPEN;

-- Save the PDB state so it opens automatically after a CDB restart
ALTER PLUGGABLE DATABASE i_20252sen087_langton_dairy_db SAVE STATE;

-- Verify PDB status
SHOW PDBS;