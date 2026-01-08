SELECT * FROM doctors WHERE specialty = 'Cardiology';
SELECT first_name, last_name, email FROM patients WHERE date_of_birth < '1980-01-01';
SELECT a.appointment_id, p.first_name AS patient_first_name, p.last_name AS patient_last_name, d.first_name AS doctor_first_name, d.last_name AS doctor_last_name, a.appointment_date, a.reason