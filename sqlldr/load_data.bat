@echo off
REM Task 2b: SQL*Loader import. Double-click to run (after 03_tables.sql).
cd /d "%~dp0"
sqlldr userid=hosp_clerk/Clerk2026@orcl control=patients.ctl log=patients.log
sqlldr userid=hosp_clerk/Clerk2026@orcl control=appointments.ctl log=appointments.log
echo ===== patients.log =====
findstr /C:"Rows" patients.log
echo ===== appointments.log =====
findstr /C:"Rows" appointments.log
pause
