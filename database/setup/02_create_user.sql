-- ============================================================================
-- Student Name : HIRWA Langton
-- Student ID   : 20252SEN087
-- Group        : Group I
-- Project Name : DairyMonitor (do Ur work)
-- Script       : 02_create_user.sql - Create PDB Admin User and Grant DBA
-- ============================================================================

-- Switch container context into the capstone PDB
ALTER SESSION SET CONTAINER = i_20252sen087_langton_dairy_db;

-- Create the PDB admin user following lab convention
CREATE USER langton_admin IDENTIFIED BY langton;

-- Grant DBA role inside the PDB
GRANT DBA TO langton_admin;

-- Verify user creation
SELECT username, account_status, created
FROM dba_users
WHERE username = 'LANGTON_ADMIN';