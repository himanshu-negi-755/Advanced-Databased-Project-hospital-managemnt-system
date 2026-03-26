USE hospital_db;

-- PROCEDURE 1 --

DELIMITER //

CREATE PROCEDURE GetPatientAppointments(IN p_patient_id INT)
BEGIN
    SELECT 
        a.appointment_id,
        a.appointment_date,
        a.status,
        d.first_name AS doctor_first_name,
        d.last_name AS doctor_last_name
    FROM Appointments a
    INNER JOIN Doctors d 
        ON a.doctor_id = d.doctor_id
    WHERE a.patient_id = p_patient_id;
END //

-- Reset delimiter
DELIMITER ;


CALL GetPatientAppointments(1);

-- PROCEDURE 2 --

DELIMITER //

CREATE PROCEDURE ProcessPayment(
    IN p_bill_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_method VARCHAR(50)
)
BEGIN
    DECLARE bill_exists INT;

    START TRANSACTION;

    -- Check if bill exists
    SELECT COUNT(*) INTO bill_exists
    FROM Bills
    WHERE bill_id = p_bill_id;

    IF bill_exists = 0 THEN
        ROLLBACK;
        SELECT 'Error: Bill does not exist' AS message;

    ELSE
        -- Insert payment --
        INSERT INTO Payments (bill_id, payment_date, amount, payment_method)
        VALUES (p_bill_id, NOW(), p_amount, p_method);

        -- Update bill --
        UPDATE Bills
        SET total_amount = total_amount - p_amount
        WHERE bill_id = p_bill_id;

        COMMIT;

        SELECT 'Payment successful' AS message;
    END IF;

END //

DELIMITER ;

CALL ProcessPayment(1, 500, 'Card');