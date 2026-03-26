USE hospital_db;

INSERT INTO Departments (department_name) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology');

INSERT INTO Patients (first_name, last_name, gender, date_of_birth, phone, city) VALUES
('John', 'Doe', 'Male', '1995-05-10', '1234567890', 'Berlin'),
('Anna', 'Smith', 'Female', '1998-03-22', '9876543210', 'Munich'),
('Ali', 'Khan', 'Male', '1992-07-15', '5555555555', 'Hamburg');


INSERT INTO Doctors (first_name, last_name, specialization, department_id) VALUES
('Dr. Max', 'Muller', 'Cardiologist', 1),
('Dr. Lisa', 'Schmidt', 'Neurologist', 2),
('Dr. Ahmed', 'Ali', 'Orthopedic', 3);

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2025-01-10', 'Completed'),
(2, 2, '2025-01-12', 'Pending'),
(3, 3, '2025-01-15', 'Completed');

INSERT INTO Treatments (appointment_id, description, cost) VALUES
(1, 'Heart Checkup', 200.00),
(2, 'Brain MRI', 500.00),
(3, 'Bone X-Ray', 150.00);

INSERT INTO Bills (appointment_id, total_amount, bill_date) VALUES
(1, 200.00, '2025-01-10'),
(2, 500.00, '2025-01-12'),
(3, 150.00, '2025-01-15');

INSERT INTO Payments (bill_id, payment_method, amount, payment_date) VALUES
(1, 'Card', 200.00, '2025-01-10'),
(2, 'Cash', 500.00, '2025-01-12'),
(3, 'Online', 150.00, '2025-01-15');



SELECT * FROM Appointments
WHERE patient_id NOT IN (SELECT patient_id FROM Patients);