
-- ==========================================
-- CITYCARE HOSPITAL DATABASE
-- ==========================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE citycare_db;

USE citycare_db;

-- ==========================================
-- STEP 2: CREATE DEPARTMENT TABLE
-- ==========================================

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

-- ==========================================
-- STEP 3: CREATE DOCTOR TABLE
-- ==========================================

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- ==========================================
-- STEP 4: CREATE PATIENT TABLE
-- ==========================================

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

-- ==========================================
-- STEP 5: CREATE APPOINTMENT TABLE
-- ==========================================

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (status IN
    ('Scheduled', 'Completed', 'Cancelled'))
);

-- ==========================================
-- STEP 6: VERIFY TABLES
-- ==========================================

SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

-- ==========================================
-- STEP 7: INSERT DEPARTMENT RECORDS
-- ==========================================

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 4);

-- ==========================================
-- STEP 8: INSERT DOCTOR RECORDS
-- ==========================================

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED101', 'Arun Kumar', 'Cardiologist', 'arun@gmail.com', 1),
('MED102', 'Anjali Thomas', 'Pediatrician', 'anjali@gmail.com', 2);

-- ==========================================
-- STEP 9: INSERT PATIENT RECORDS
-- ==========================================

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Raj', '2000-05-15', '9876543210', 'A+'),
('Meera Nair', '1998-08-20', '9876543211', 'O+');

-- ==========================================
-- STEP 10: INSERT APPOINTMENT RECORDS
-- ==========================================

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES
('2026-12-10', '10:30:00', 1, 1),
('2026-12-11', '11:00:00', 2, 2);

-- ==========================================
-- STEP 11: DISPLAY ALL RECORDS
-- ==========================================

SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;

-- ==========================================
