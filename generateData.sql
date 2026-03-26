USE hospital_db;

INSERT INTO Patients (first_name, last_name, gender, date_of_birth, phone, city)
SELECT 
    CONCAT('Name', FLOOR(RAND()*1000)),
    CONCAT('Surname', FLOOR(RAND()*1000)),
    ELT(FLOOR(1 + RAND()*3), 'Male', 'Female', 'Other'),
    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*20000) DAY),
    LPAD(FLOOR(RAND()*1000000000), 10, '0'),
    CONCAT('City', FLOOR(RAND()*100))
FROM information_schema.tables
LIMIT 100;

select * from Patients;

INSERT INTO Doctors (first_name, last_name, specialization, department_id)
SELECT 
    CONCAT('Dr. Name', FLOOR(RAND()*1000)),
    CONCAT('Surname', FLOOR(RAND()*1000)),

    ELT(FLOOR(1 + RAND()*10),
        'Cardiologist','Neurologist','Orthopedic','Pediatrician',
        'Dermatologist','Oncologist','Radiologist','Gynecologist',
        'Emergency Physician','Urologist'),

    d.department_id

FROM (
    SELECT department_id 
    FROM Departments 
    ORDER BY RAND() 
    LIMIT 100
) d;

select * from Doctors;


INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
SELECT 
    (SELECT patient_id FROM Patients ORDER BY RAND() LIMIT 1),
    (SELECT doctor_id FROM Doctors ORDER BY RAND() LIMIT 1),
    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*365) DAY),

    ELT(FLOOR(1 + RAND()*3),
        'Scheduled','Completed','Cancelled')

FROM information_schema.tables
LIMIT 100;

select * from Appointments;


SHOW TRIGGERS LIKE 'Treatments';

DROP TRIGGER IF EXISTS update_bill_after_treatment;

DELIMITER $$

CREATE TRIGGER update_bill_after_treatment
AFTER INSERT ON Treatments
FOR EACH ROW
BEGIN
    UPDATE Bills
    SET total_amount = total_amount + NEW.cost
    WHERE appointment_id = NEW.appointment_id;
END$$

DELIMITER ;

INSERT INTO Treatments (appointment_id, description, cost)
SELECT 
    (SELECT appointment_id FROM Appointments ORDER BY RAND() LIMIT 1),

    ELT(FLOOR(1 + RAND()*10),
        'Heart Checkup','Brain MRI','Bone X-Ray','Blood Test',
        'Skin Treatment','Cancer Therapy','Ultrasound','Vaccination',
        'Emergency Care','Kidney Check'),

    ROUND(50 + (RAND()*950), 2)

FROM information_schema.tables
LIMIT 100;

select * from Treatments;

INSERT INTO Bills (appointment_id, total_amount, bill_date)
SELECT 
    (SELECT appointment_id FROM Appointments ORDER BY RAND() LIMIT 1),

    ROUND(100 + (RAND()*1900), 2),  -- amount between 100–2000

    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*365) DAY)

FROM information_schema.tables
LIMIT 100;

select * from Bills;

INSERT INTO Payments (bill_id, payment_method, amount, payment_date)
SELECT 
    (SELECT bill_id FROM Bills ORDER BY RAND() LIMIT 1),

    ELT(FLOOR(1 + RAND()*4),
        'Cash','Card','Online','Insurance'),

    ROUND(50 + (RAND()*1950), 2),  -- amount between 50–2000

    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*365) DAY)

FROM information_schema.tables
LIMIT 100;

select * from Payments;
