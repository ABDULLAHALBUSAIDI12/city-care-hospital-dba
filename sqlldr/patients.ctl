-- patients.ctl : SQL*Loader control file for the PATIENTS table
-- SKIP=1 ignores the header row that Excel writes into the CSV file
OPTIONS (SKIP=1, ERRORS=5)
LOAD DATA
INFILE 'patients.csv'
BADFILE 'patients.bad'
DISCARDFILE 'patients.dsc'
APPEND
INTO TABLE patients
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
  patient_id,
  full_name,
  gender,
  date_of_birth   DATE "YYYY-MM-DD",
  national_id,
  phone,
  city,
  blood_group,
  diagnosis
)
