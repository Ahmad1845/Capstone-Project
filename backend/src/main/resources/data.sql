-- Insert Admin (Role 0 or string 'ADMIN' depending on JPA Enum mapping. Assume string 'ADMIN')
INSERT INTO users (id, email, password, role, first_name, last_name, phone) VALUES (1, 'admin@smartcare.com', 'adminpass', 'ADMIN', 'Super', 'Admin', '1234567890');
INSERT INTO admins (id) VALUES (1);

-- Insert Doctors
INSERT INTO users (id, email, password, role, first_name, last_name, phone) VALUES (2, 'doc1@smartcare.com', 'docpass', 'DOCTOR', 'John', 'Doe', '1111111111');
INSERT INTO doctors (id, specialization) VALUES (2, 'Cardiology');

INSERT INTO users (id, email, password, role, first_name, last_name, phone) VALUES (3, 'doc2@smartcare.com', 'docpass', 'DOCTOR', 'Jane', 'Smith', '2222222222');
INSERT INTO doctors (id, specialization) VALUES (3, 'Neurology');

-- Insert Patients
INSERT INTO users (id, email, password, role, first_name, last_name, phone) VALUES (4, 'pat1@smartcare.com', 'patpass', 'PATIENT', 'Alice', 'Brown', '3333333333');
INSERT INTO patients (id, insurance_id) VALUES (4, 'INS-001');

INSERT INTO users (id, email, password, role, first_name, last_name, phone) VALUES (5, 'pat2@smartcare.com', 'patpass', 'PATIENT', 'Bob', 'White', '4444444444');
INSERT INTO patients (id, insurance_id) VALUES (5, 'INS-002');

-- Insert Appointments
INSERT INTO appointments (id, patient_id, doctor_id, appointment_date, status, notes) VALUES (1, 4, 2, '2026-05-01 10:00:00', 'SCHEDULED', 'Routine checkup');
INSERT INTO appointments (id, patient_id, doctor_id, appointment_date, status, notes) VALUES (2, 5, 3, '2026-05-02 11:30:00', 'COMPLETED', 'Follow-up visit');
