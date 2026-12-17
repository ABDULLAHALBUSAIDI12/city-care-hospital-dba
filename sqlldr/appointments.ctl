-- appointments.ctl : SQL*Loader control file for the APPOINTMENTS table
-- Load PATIENTS first, because APPOINTMENTS has a foreign key to it
OPTIONS (SKIP=1, ERRORS=5)
LOAD DATA
INFILE 'appointments.csv'
BADFILE 'appointments.bad'
DISCARDFILE 'appointments.dsc'
APPEND
INTO TABLE appointments
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
  appointment_id,
  patient_id,
  doctor_name,
  department,
  appointment_date  DATE "YYYY-MM-DD",
  status,
  fee
)
