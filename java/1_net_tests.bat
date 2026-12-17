@echo off
REM Task 1.3: listener and Oracle Net tests. Double-click to run.
echo ===== lsnrctl status =====
lsnrctl status
pause
echo ===== tnsping orcl =====
tnsping orcl
pause
