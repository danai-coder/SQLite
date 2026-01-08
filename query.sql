
CREATE TABLE if not exists patients (
    patient_id INT PRIMARY KEY NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1) CHECK (gender in ('M', 'F')) NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE if not EXISTS doctors (
    doctor_id INT PRIMARY KEY NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100),
    phone_number VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE if NOT EXISTS appointments (
    appointment_id INT PRIMARY KEY NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date TIMESTAMP NOT NULL,
    reason TEXT,
    status VARCHAR(20) CHECK (status IN ('scheduled', 'completed', 'canceled')) DEFAULT 'scheduled',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
CREATE TABLE IF NOT EXISTS diagnoses (
    diagnosis_id INT PRIMARY KEY NOT NULL,
    appointment_id INT NOT NULL,
    diagnosis TEXT NOT NULL,
    treatment_plan TEXT CHECK (treatment_plan IN ('medication', 'therapy', 'surgery', 'lifestyle changes')) DEFAULT 'medication' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
CREATE TABLE IF NOT EXISTS prescriptions (
    prescription_id INT PRIMARY KEY NOT NULL,
    diagnosis_id INT NOT NULL,
    medication_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    frequency VARCHAR(50) NOT NULL,
    duration VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (diagnosis_id) REFERENCES diagnoses(diagnosis_id)
);
CREATE TABLE IF NOT EXISTS billing (
    billing_id INT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    billing_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) CHECK (status IN ('paid', 'unpaid', 'pending')) DEFAULT 'pending',
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT OR IGNORE INTO patients (patient_id, first_name, last_name, date_of_birth, gender, phone_number, email, address) VALUES
(1, 'John', 'Doe', '1980-05-15', 'M', '123-456-7890', 'doe@email.com', '123 Main St, Knoxville, USA'),
(2, 'Jane', 'Smith', '1990-08-22', 'F', '987-654-3210', 'jane@email.com', '456 Oak St, Seattle, USA'),
(3, 'Alice', 'Johnson', '1975-12-30', 'F', '555-123-4567', 'alice@email.com', '789 Pine St, Austin, USA'),
(4, 'Bob', 'Brown', '1985-03-10', 'M', '444-987-6543', 'bob@email.com', '321 Maple St, Denver, USA'),
(5, 'Charlie', 'Davis', '2000-07-25', 'M', '333-222-1111', 'charlie@mail.com', '654 Cedar St, Miami, USA'),
(6, 'Diana', 'Miller', '1995-11-05', 'F', '222-333-4444', 'diana@mail.com', '987 Birch St, Boston, USA'),
(7, 'Ethan', 'Wilson', '1988-02-14', 'M', '111-222-3333', 'ethan@mail.com', '159 Spruce St, Chicago, USA'),
(8, 'Fiona', 'Moore', '1970-09-18', 'F', '666-777-8888', 'fiona@mail.com', '753 Willow St, San Francisco, USA'),
(9, 'George', 'Taylor', '1992-04-27', 'M', '999-000-1111', 'george@mail.com', '852 Aspen St, Portland, USA'),
(10, 'Hannah', 'Anderson', '1983-06-12', 'F', '888-999-0000', 'hanna@mail.com', '951 Fir St, Las Vegas, USA');

INSERT OR IGNORE INTO doctors (doctor_id, first_name, last_name, specialty, phone_number, email) VALUES
(1, 'Dr. Emily', 'Clark', 'Cardiology', '555-111-2222', 'Emily@doc.com'),
(2, 'Dr. Michael', 'Lee', 'Dermatology', '555-333-4444', 'Micheal@doc.com'),
(3, 'Dr. Sarah', 'Walker', 'Pediatrics', '555-555-6666', 'Sarah@doc.com'),
(4, 'Dr. David', 'Hall', 'Orthopedics', '555-777-8888', 'David@doc.com'),
(5, 'Dr. Laura', 'Allen', 'Neurology', '555-999-0000', 'Laura@doc.com');
INSERT OR IGNORE INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, reason, status) VALUES
(1, 1, 1, '2024-07-01 10:00:00', 'Routine check-up', 'scheduled'),
(2, 2, 2, '2024-07-02 11:30:00', 'Skin rash', 'scheduled'),
(3, 3, 3, '2024-07-03 09:00:00', 'Child vaccination', 'scheduled'),
(4, 4, 4, '2024-07-04 14:00:00', 'Knee pain', 'scheduled'),
(5, 5, 5, '2024-07-05 13:00:00', 'Headache', 'scheduled'),
(6, 6, 1, '2024-07-06 15:30:00', 'Heart palpitations', 'scheduled'),
(7, 7, 2, '2024-07-07 10:15:00', 'Acne treatment', 'scheduled'),
(8, 8, 3, '2024-07-08 12:45:00', 'Flu symptoms', 'scheduled'),
(9, 9, 4, '2024-07-09 16:00:00', 'Back pain', 'scheduled'),
(10, 10, 5, '2024-07-10 11:00:00', 'Migraine', 'scheduled');    

INSERT OR IGNORE INTO diagnoses (diagnosis_id, appointment_id, diagnosis, treatment_plan) VALUES
(1, 1, 'Healthy', 'lifestyle changes'),
(2, 2, 'Eczema', 'medication'),
(3, 3, 'Immunization up to date', 'lifestyle changes'),
(4, 4, 'Meniscus tear', 'surgery'),
(5, 5, 'Tension headache', 'medication'),
(6, 6, 'Arrhythmia', 'medication'),
(7, 7, 'Mild acne', 'medication'),
(8, 8, 'Influenza', 'medication'),
(9, 9, 'Muscle strain', 'therapy'),
(10, 10, 'Chronic migraine', 'medication');

INSERT OR IGNORE INTO prescriptions (prescription_id, diagnosis_id, medication_name, dosage, frequency, duration) VALUES
(1, 2, 'Hydrocortisone cream', 'Apply thin layer', 'Twice daily', '2 weeks'),
(2, 5, 'Ibuprofen', '200 mg', 'Every 6 hours', '5 days'),
(3, 6, 'Beta-blockers', '50 mg', 'Once daily', '30 days'),
(4, 7, 'Benzoyl peroxide gel', 'Apply thin layer', 'Once daily', '4 weeks'),
(5, 8, 'Oseltamivir', '75 mg', 'Twice daily', '5 days'),
(6, 10, 'Sumatriptan', '50 mg', 'As needed', 'As needed');

INSERT OR IGNORE INTO billing (billing_id, appointment_id, amount, billing_date, status) VALUES
(1, 1, 150.00, '2024-07-01 12:00:00', 'paid'),
(2, 2, 200.00, '2024-07-02 13:30:00', 'unpaid'),
(3, 3, 100.00, '2024-07-03 10:00:00', 'paid'),
(4, 4, 250.00, '2024-07-04 15:00:00', 'pending'),
(5, 5, 180.00, '2024-07-05 14:00:00', 'paid'),
(6, 6, 220.00, '2024-07-06 16:30:00', 'unpaid'),
(7, 7, 130.00, '2024-07-07 11:15:00', 'paid'),
(8, 8, 160.00, '2024-07-08 13:45:00', 'pending'),
(9, 9, 240.00, '2024-07-09 17:00:00', 'unpaid'),
(10, 10, 190.00, '2024-07-10 12:00:00', 'paid');


