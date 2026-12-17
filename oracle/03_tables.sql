-- Task 2b  Tables  (run in SQL*Plus as HOSP_CLERK:  CONNECT hosp_clerk/Clerk2026@orcl)
CREATE TABLE patients (
  patient_id     NUMBER(6)      CONSTRAINT pk_patients PRIMARY KEY,
  full_name      VARCHAR2(60)   NOT NULL,
  gender         CHAR(1)        CONSTRAINT ck_pat_gender CHECK (gender IN ('M','F')),
  date_of_birth  DATE           NOT NULL,
  national_id    VARCHAR2(12)   NOT NULL CONSTRAINT uq_pat_nid UNIQUE,   -- sensitive
  phone          VARCHAR2(15),                                           -- sensitive
  city           VARCHAR2(30),
  blood_group    VARCHAR2(3),
  diagnosis      VARCHAR2(100)                                           -- sensitive
);

CREATE TABLE appointments (
  appointment_id    NUMBER(6)     CONSTRAINT pk_appointments PRIMARY KEY,
  patient_id        NUMBER(6)     NOT NULL
                    CONSTRAINT fk_app_patient REFERENCES patients (patient_id),
  doctor_name       VARCHAR2(60)  NOT NULL,
  department        VARCHAR2(30)  NOT NULL,
  appointment_date  DATE          NOT NULL,
  status            VARCHAR2(12)  CONSTRAINT ck_app_status
                    CHECK (status IN ('Completed','Scheduled','Cancelled')),
  fee               NUMBER(7,2)   DEFAULT 0
);

DESCRIBE patients
DESCRIBE appointments
SELECT table_name, tablespace_name FROM user_tables;
