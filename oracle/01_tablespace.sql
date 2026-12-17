-- Task 1.4  Tablespace management  (run in SQL*Plus as SYSTEM or SYS AS SYSDBA)
-- Change the folder below if your Oracle data files are in another place.
SET LINESIZE 150
COLUMN file_name FORMAT A60
COLUMN tablespace_name FORMAT A15

-- Create the tablespace for the hospital data
CREATE TABLESPACE hospital_tbs
  DATAFILE 'C:\oracle\product\10.2.0\oradata\orcl\hospital_tbs01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 200M
  EXTENT MANAGEMENT LOCAL
  SEGMENT SPACE MANAGEMENT AUTO;

-- Command 1: add a second data file to give the tablespace more space
ALTER TABLESPACE hospital_tbs
  ADD DATAFILE 'C:\oracle\product\10.2.0\oradata\orcl\hospital_tbs02.dbf' SIZE 20M;

-- Command 2: make the second data file bigger
ALTER DATABASE
  DATAFILE 'C:\oracle\product\10.2.0\oradata\orcl\hospital_tbs02.dbf' RESIZE 40M;

-- Command 3: make the tablespace read only, then read write again
ALTER TABLESPACE hospital_tbs READ ONLY;
SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name = 'HOSPITAL_TBS';
ALTER TABLESPACE hospital_tbs READ WRITE;

-- Command 4: take the tablespace offline, then bring it online again
ALTER TABLESPACE hospital_tbs OFFLINE NORMAL;
SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name = 'HOSPITAL_TBS';
ALTER TABLESPACE hospital_tbs ONLINE;

-- Command 5: check the tablespace and its data files in the data dictionary
SELECT tablespace_name, status, contents, extent_management
FROM   dba_tablespaces
WHERE  tablespace_name = 'HOSPITAL_TBS';

SELECT file_name, tablespace_name, bytes/1024/1024 AS size_mb, autoextensible
FROM   dba_data_files
WHERE  tablespace_name = 'HOSPITAL_TBS';

-- Only if you need to remove everything and start again:
-- DROP TABLESPACE hospital_tbs INCLUDING CONTENTS AND DATAFILES;
