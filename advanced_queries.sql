USE hospital_db;

-- INNER JOIN - Patients + Doctors + Appointments --
SELECT 
    p.patient_id,
    p.first_name AS patient_name,
    d.first_name AS doctor_name,
    a.appointment_date,
    a.status
FROM Patients p
INNER JOIN Appointments a ON p.patient_id = a.patient_id
INNER JOIN Doctors d ON a.doctor_id = d.doctor_id;



-- Appointment + Treatment details --
SELECT 
    a.appointment_id,
    p.first_name,
    t.description,
    t.cost
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Treatments t ON a.appointment_id = t.appointment_id;


-- LEFT JOIN: All patients --
SELECT 
    p.patient_id,
    p.first_name,
    a.appointment_id
FROM Patients p
LEFT JOIN Appointments a 
ON p.patient_id = a.patient_id;


-- Full hospital view --
SELECT 
    p.first_name AS patient,
    d.first_name AS doctor,
    t.description,
    t.cost
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
JOIN Treatments t ON a.appointment_id = t.appointment_id;


-- AGGREGATION FUNCTIONS --

-- We will do count function--
SELECT COUNT(*) AS total_patients FROM Patients;

-- we will do sum --
SELECT SUM(cost) AS total_revenue FROM Treatments;

-- we will do avg --

SELECT AVG(cost) AS avg_cost FROM Treatments;
-- we will do max / min --

SELECT MAX(cost) FROM Treatments;
SELECT MIN(cost) FROM Treatments;

-- GROUP BY--

-- Appointments per Doctor --
SELECT 
    doctor_id,
    COUNT(*) AS total_appointments
FROM Appointments
GROUP BY doctor_id;


-- total Revenue per Patient --
SELECT 
    p.patient_id,
    p.first_name,
    SUM(t.cost) AS total_spent
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Treatments t ON a.appointment_id = t.appointment_id
GROUP BY p.patient_id, p.first_name;

-- HAVING --
SELECT 
    doctor_id,
    COUNT(*) AS total_appointments
FROM Appointments
GROUP BY doctor_id
HAVING COUNT(*) > 2;

-- doctors with many appointments --
SELECT 
    doctor_id,
    COUNT(*) AS total_appointments
FROM Appointments
GROUP BY doctor_id
HAVING COUNT(*) > 2;


-- Patients spending more than 500 --
SELECT 
    p.patient_id,
    SUM(t.cost) AS total_spent
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Treatments t ON a.appointment_id = t.appointment_id
GROUP BY p.patient_id
HAVING SUM(t.cost) > 500;

-- most active doctor --
SELECT doctor_id, COUNT(*) AS total
FROM Appointments
GROUP BY doctor_id
ORDER BY total DESC
LIMIT 1;

-- patients without appointments --
SELECT p.*
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- total billing per day --
SELECT bill_date, SUM(total_amount)
FROM Bills
GROUP BY bill_date;
