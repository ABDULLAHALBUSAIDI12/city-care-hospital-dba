@echo off
REM Task 1.3: compile and run the Java client. Double-click to run.
REM First open OracleConnectionTest.java in Notepad and set PASSWORD to your SYSTEM password.
cd /d "%~dp0"
set OH=C:\oracle\product\10.2.0\db_1
set JB=
if exist "%OH%\jdk\bin\javac.exe" set JB=%OH%\jdk\bin\
echo ===== java -version =====
"%JB%java" -version
pause
echo ===== compile =====
"%JB%javac" OracleConnectionTest.java
echo ===== run =====
"%JB%java" -cp ".;%OH%\jdbc\lib\ojdbc14.jar" OracleConnectionTest
pause
