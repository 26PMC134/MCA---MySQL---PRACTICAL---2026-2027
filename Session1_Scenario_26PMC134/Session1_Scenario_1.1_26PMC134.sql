-- STEP 12: TEST CONSTRAINTS
-- Execute each test separately.
-- These queries are expected to produce errors.
-- ==========================================

-- TEST 1: Invalid department ID
-- Error: Foreign key constraint fails.
-- Reason: Department ID 99 does not exist.

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED103', 'Vishnu Raj', 'Surgeon', 'vishnu@gmail.com', 99);

-- TEST 2: Invalid blood group
-- Error: Check constraint fails.
-- Reason: C+ is not a valid blood group.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Akhil', '2001-03-12', '9876543212', 'C+');

-- TEST 3: Duplicate phone number
-- First insertion succeeds.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Ravi', '1999-04-10', '9999999999', 'B+');

-- Second insertion fails.
-- Error: Duplicate entry.
-- Reason: Phone number must be unique.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Ramesh', '2000-06-15', '9999999999', 'O-');

-- TEST 4: Doctor name is missing
-- Error: Cannot be null.
-- Reason: doctor_name has NOT NULL constraint.

INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('MED104', 'Neurologist', 'doctor@gmail.com', 1);

-- ==========================================
-- END OF CITYCARE HOSPITAL DATABASE
-- ==========================================