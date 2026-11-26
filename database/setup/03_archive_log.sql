-- ============================================================================
-- Student Name : HIRWA Langton
-- Student ID   : 20252SEN087
-- Group        : Group I
-- Project Name : DairyMonitor (do Ur work)
-- Script       : 04_archive_log.sql - Archive Log Mode Check & Configuration
-- ============================================================================

/*
  EXPLANATION (CDB vs. PDB Scope for Archive Logging):
  Archive logging operates at the Container Database (CDB) level because all
  Pluggable Databases (PDBs) share a single set of online redo log files and
  one background Archiver (ARCn) process managed by the CDB instance. Since
  redo logs capture recovery records across the entire container simultaneously,
  archiving cannot be isolated or toggled for an individual PDB.
*/

-- Switch to CDB$ROOT to inspect archive log mode
ALTER SESSION SET CONTAINER = CDB$ROOT;

-- Check and display current archive log mode
SELECT name, log_mode FROM v$database;
ARCHIVE LOG LIST;

-- ============================================================================
-- LOCAL INSTALLATION ONLY (Do NOT run these commands on the shared lab server)
-- ============================================================================
/*
SHUTDOWN IMMEDIATE;
STARTUP MOUNT;
ALTER DATABASE ARCHIVELOG;
ALTER DATABASE OPEN;
ARCHIVE LOG LIST;
*/

-- Configure Enterprise Manager Express HTTPS port for the PDB (55 + 87 = 5587)
ALTER SESSION SET CONTAINER = i_20252sen087_langton_dairy_db;
EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5587);