USE hospital_db;


-- basic tarnsaction --

START TRANSACTION;

-- Step 1: Insert payment --
INSERT INTO Payments (bill_id, payment_date, amount, payment_method)
VALUES (1, NOW(), 500, 'Card');

-- Step 2: Update bill amount --
UPDATE Bills
SET total_amount = total_amount - 500
WHERE bill_id = 1;

COMMIT;


-- advanced procedures --
DELIMITER //

CREATE PROCEDURE ProcessPayment(
    IN p_bill_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_method VARCHAR(50)
)
BEGIN
    DECLARE bill_exists INT;

    START TRANSACTION;

    -- we will Check if bill exists --
    SELECT COUNT(*) INTO bill_exists
    FROM Bills
    WHERE bill_id = p_bill_id;

    IF bill_exists = 0 THEN
        -- Rollback if bill not found --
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


-- WE WILL CALL PROCEDURE --
CALL ProcessPayment(1, 500, 'Card');

