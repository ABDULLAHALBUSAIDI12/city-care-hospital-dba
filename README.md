# City Care Hospital: Database Administration Mini Project

Code for the COMP 30021.1 Database Administration mini project. The project builds and manages a database for City Care Hospital with Oracle Database 10g, and a small web application with Flask and SQLite.

## Contents

| Folder | Task | What it contains |
| --- | --- | --- |
| `java/` | Task 1.3 | JDBC client that tests the client-server connection, sample `listener.ora` and `tnsnames.ora`, and batch files for the listener and Java tests |
| `oracle/01_tablespace.sql` | Task 1.4 | Creates the `HOSPITAL_TBS` tablespace and runs five management commands |
| `oracle/02_user_role_profile.sql` | Task 2a | User, role, profile, and additional user management commands |
| `oracle/03_tables.sql` | Task 2b | `PATIENTS` and `APPOINTMENTS` tables |
| `data/` and `sqlldr/` | Task 2b | Excel data, CSV files, SQL*Loader control files, and the load batch file |
| `oracle/04_view.sql` | Task 2b | Complex view `PATIENT_VISIT_SUMMARY` that hides sensitive data |
| `flask_app/` | Task 2c | Flask and SQLite application with two tables and a simple view |
| `oracle/05_backup_recovery_commands.txt` | Task 2d | Logical backup and recovery commands (Export and Import) |

## How to run the Oracle part

Oracle Database 10g must be installed and the listener must be running.

1. In SQL*Plus as `SYSTEM`, run `oracle/01_tablespace.sql`, then `oracle/02_user_role_profile.sql`.
2. Connect as `hosp_clerk` and run `oracle/03_tables.sql`.
3. Run `sqlldr/load_data.bat` to import the CSV data.
4. As `hosp_clerk`, run `oracle/04_view.sql`.

If Oracle is installed in another folder, change the data file paths in `01_tablespace.sql`.

## How to run the Java connection test

1. Open `java/OracleConnectionTest.java` and set `PASSWORD` to the password of the `SYSTEM` user.
2. Run `java/1_net_tests.bat` to check the listener.
3. Run `java/2_java_test.bat` to compile and run the client.

## How to run the Flask application

```
cd flask_app
pip install flask
python app.py
```

Open http://127.0.0.1:5000 in a browser. To print the query results in the terminal, run `python run_queries.py`.

## Note

All patient names and records in this project are sample data made for the coursework. The database passwords in the scripts are test values for a local practice database.
