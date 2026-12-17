-- Task 2a  User management  (run in SQL*Plus as SYSTEM)
SET LINESIZE 150
COLUMN username FORMAT A15
COLUMN profile FORMAT A20
COLUMN account_status FORMAT A18
COLUMN default_tablespace FORMAT A18
COLUMN resource_name FORMAT A25
COLUMN limit FORMAT A12
COLUMN role FORMAT A18
COLUMN privilege FORMAT A20
COLUMN grantee FORMAT A15
COLUMN granted_role FORMAT A18

-- 2a.1  One user, one role, privileges to the role, role to the user
CREATE USER hosp_clerk IDENTIFIED BY Clerk2026
  DEFAULT TABLESPACE hospital_tbs
  TEMPORARY TABLESPACE temp
  QUOTA 20M ON hospital_tbs;

CREATE ROLE hosp_clerk_role;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO hosp_clerk_role;

GRANT hosp_clerk_role TO hosp_clerk;

SELECT username, default_tablespace, account_status FROM dba_users WHERE username = 'HOSP_CLERK';
SELECT role, privilege FROM role_sys_privs WHERE role = 'HOSP_CLERK_ROLE';
SELECT grantee, granted_role FROM dba_role_privs WHERE grantee = 'HOSP_CLERK';

-- 2a.2  Profile with resource limits and password restrictions
-- Resource limits are only enforced when RESOURCE_LIMIT is TRUE
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;

CREATE PROFILE hosp_clerk_profile LIMIT
  SESSIONS_PER_USER      2
  IDLE_TIME              15
  CONNECT_TIME           480
  FAILED_LOGIN_ATTEMPTS  3
  PASSWORD_LOCK_TIME     1
  PASSWORD_LIFE_TIME     60;

ALTER USER hosp_clerk PROFILE hosp_clerk_profile;

SHOW PARAMETER resource_limit
SELECT username, profile FROM dba_users WHERE username = 'HOSP_CLERK';
SELECT resource_name, limit FROM dba_profiles
WHERE  profile = 'HOSP_CLERK_PROFILE' AND limit <> 'DEFAULT';

-- 2a.3  Additional user and role management commands
-- Extra command 1: lock the account, check it, then unlock it
ALTER USER hosp_clerk ACCOUNT LOCK;
SELECT username, account_status FROM dba_users WHERE username = 'HOSP_CLERK';
ALTER USER hosp_clerk ACCOUNT UNLOCK;

-- Extra command 2: give a privilege to the role, then take it away again
GRANT CREATE SEQUENCE TO hosp_clerk_role;
SELECT role, privilege FROM role_sys_privs WHERE role = 'HOSP_CLERK_ROLE';
REVOKE CREATE SEQUENCE FROM hosp_clerk_role;
SELECT role, privilege FROM role_sys_privs WHERE role = 'HOSP_CLERK_ROLE';

-- Extra command 3: change the password of the user
ALTER USER hosp_clerk IDENTIFIED BY Clerk2026;
