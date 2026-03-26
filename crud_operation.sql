USE hospital_db;


--  insert of multiple data --
INSERT INTO Patients (first_name, last_name, gender, date_of_birth, phone, city)
VALUES 
('Michael', 'Jordan', 'Male', '1985-02-17', '999888777', 'Berlin'),
('Sophia', 'Miller', 'Female', '1992-07-21', '888777666', 'Munich'),
('Liam', 'Brown', 'Male', '1988-11-05', '777666555', 'Hamburg'),
('Emma', 'Wilson', 'Female', '1995-03-12', '666555444', 'Frankfurt');

-- READ OF MULTIPLE DATA --

SELECT * FROM Patients;

SELECT patient_id, first_name, last_name, gender
FROM Patients
WHERE gender IN ('Male', 'Female');

SELECT * FROM Patients
WHERE date_of_birth BETWEEN '1985-01-01' AND '2000-12-31';

SELECT * FROM Patients
ORDER BY first_name ASC;


-- UPDATE MULTIPLE DATA --
SET SQL_SAFE_UPDATES = 0;

UPDATE Patients
SET phone = '000000000'
WHERE gender = 'Male';

UPDATE Treatments
SET cost = cost * 1.10;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_date < '2026-04-01';

SET SQL_SAFE_UPDATES = 1;


-- DELETE MULTIPLE DATA --
SET SQL_SAFE_UPDATES = 0;

DELETE FROM Appointments
WHERE status = 'Cancelled';

DELETE FROM Payments
WHERE amount < 200;

DELETE FROM Patients
WHERE phone IS NULL;

SET SQL_SAFE_UPDATES = 1;
