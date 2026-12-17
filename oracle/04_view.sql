-- Task 2b  Complex view  (run as HOSP_CLERK after the SQL*Loader import)
SET LINESIZE 160
COLUMN full_name FORMAT A20
COLUMN city FORMAT A8
COLUMN phone_masked FORMAT A13
COLUMN departments_visited FORMAT 99

SELECT COUNT(*) AS patient_rows FROM patients;
SELECT COUNT(*) AS appointment_rows FROM appointments;

-- The view joins two tables, groups the rows and uses functions.
-- It hides NATIONAL_ID, DIAGNOSIS, DATE_OF_BIRTH and most of the PHONE number.
CREATE OR REPLACE VIEW patient_visit_summary AS
SELECT p.patient_id,
       p.full_name,
       p.gender,
       TRUNC(MONTHS_BETWEEN(SYSDATE, p.date_of_birth) / 12)        AS age,
       p.city,
       '********' || SUBSTR(p.phone, -3)                           AS phone_masked,
       COUNT(a.appointment_id)                                     AS total_appointments,
       COUNT(DISTINCT a.department)                                AS departments_visited,
       MAX(a.appointment_date)                                     AS last_appointment,
       NVL(SUM(CASE WHEN a.status = 'Completed' THEN a.fee END), 0) AS total_fees_paid
FROM   patients p
       LEFT OUTER JOIN appointments a ON a.patient_id = p.patient_id
GROUP  BY p.patient_id, p.full_name, p.gender, p.date_of_birth, p.city, p.phone
WITH READ ONLY;

SELECT * FROM patient_visit_summary ORDER BY patient_id;

-- ---------------------------------------------------------------
-- Showing that the view restricts access (run this part as SYSTEM)
-- ---------------------------------------------------------------
-- CONNECT system/<password>@orcl
-- CREATE USER hosp_report IDENTIFIED BY Report2026;
-- GRANT CREATE SESSION TO hosp_report;
-- GRANT SELECT ON hosp_clerk.patient_visit_summary TO hosp_report;
--
-- CONNECT hosp_report/Report2026@orcl
-- SELECT * FROM hosp_clerk.patient_visit_summary;   -- works
-- SELECT * FROM hosp_clerk.patients;                -- ORA-00942: table or view does not exist
