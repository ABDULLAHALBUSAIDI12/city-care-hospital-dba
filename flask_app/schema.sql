-- City Care Hospital : SQLite schema for the Flask application (Task 2c)
DROP VIEW  IF EXISTS patient_public_view;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS patients;

-- Table 1: patients (national_id, phone and diagnosis are sensitive)
CREATE TABLE patients (
    patient_id    INTEGER PRIMARY KEY,
    full_name     TEXT NOT NULL,
    gender        TEXT CHECK (gender IN ('M','F')),
    date_of_birth TEXT NOT NULL,
    national_id   TEXT NOT NULL UNIQUE,
    phone         TEXT,
    city          TEXT,
    diagnosis     TEXT
);

-- Table 2: appointments (each appointment belongs to one patient)
CREATE TABLE appointments (
    appointment_id   INTEGER PRIMARY KEY,
    patient_id       INTEGER NOT NULL,
    doctor_name      TEXT NOT NULL,
    department       TEXT NOT NULL,
    appointment_date TEXT NOT NULL,
    status           TEXT CHECK (status IN ('Completed','Scheduled','Cancelled')),
    fee              REAL DEFAULT 0,
    FOREIGN KEY (patient_id) REFERENCES patients (patient_id)
);

INSERT INTO patients VALUES (1001,'Ahmed Al Balushi','M','1985-03-14','10458832','96891234501','Muscat','Type 2 diabetes');
INSERT INTO patients VALUES (1002,'Fatma Al Harthy','F','1992-07-22','11873345','96892345602','Seeb','Asthma');
INSERT INTO patients VALUES (1003,'Salim Al Rawahi','M','1978-11-05','09922471','96893456703','Nizwa','Hypertension');
INSERT INTO patients VALUES (1004,'Maryam Al Lawati','F','2001-01-30','13566209','96894567804','Muscat','Migraine');
INSERT INTO patients VALUES (1005,'Khalid Al Hinai','M','1969-09-18','08711953','96895678905','Sohar','Coronary artery disease');
INSERT INTO patients VALUES (1006,'Aisha Al Busaidi','F','1988-05-09','10990146','96896789006','Muscat','Pregnancy follow-up');

INSERT INTO appointments VALUES (5001,1001,'Dr. Rashid Al Zadjali','Endocrinology','2026-10-05','Completed',15.00);
INSERT INTO appointments VALUES (5002,1002,'Dr. Laila Al Amri','Pulmonology','2026-10-07','Completed',12.00);
INSERT INTO appointments VALUES (5003,1003,'Dr. Omar Al Shukaili','Cardiology','2026-10-12','Completed',20.00);
INSERT INTO appointments VALUES (5004,1001,'Dr. Rashid Al Zadjali','Endocrinology','2026-11-02','Completed',15.00);
INSERT INTO appointments VALUES (5005,1005,'Dr. Omar Al Shukaili','Cardiology','2026-11-04','Completed',20.00);
INSERT INTO appointments VALUES (5006,1006,'Dr. Huda Al Riyami','Obstetrics','2026-11-10','Completed',18.00);
INSERT INTO appointments VALUES (5007,1004,'Dr. Laila Al Amri','Neurology','2026-11-20','Cancelled',0.00);
INSERT INTO appointments VALUES (5008,1001,'Dr. Rashid Al Zadjali','Endocrinology','2026-12-28','Scheduled',15.00);

-- Simple view: one table, no joins, only the non-sensitive columns
CREATE VIEW patient_public_view AS
SELECT patient_id, full_name, gender, city
FROM   patients;
