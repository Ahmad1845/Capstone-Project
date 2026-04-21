DROP PROCEDURE IF EXISTS GetAppointmentsByDoctor;
CREATE PROCEDURE GetAppointmentsByDoctor(IN doc_id BIGINT) SELECT * FROM appointments WHERE doctor_id = doc_id;

DROP PROCEDURE IF EXISTS GetPatientHistory;
CREATE PROCEDURE GetPatientHistory(IN pat_id BIGINT) SELECT * FROM appointments WHERE patient_id = pat_id AND status = 'COMPLETED';
