USE TelecomDB;

DELIMITER //

CREATE PROCEDURE sp_recharge(
    IN p_subscriber_id INT,
    IN p_plan_id INT,
    IN p_amount DECIMAL(10,2),
    OUT p_new_balance DECIMAL(10,2)
)
BEGIN
    DECLARE v_plan_count INT DEFAULT 0;
    DECLARE v_subscriber_count INT DEFAULT 0;

    -- Handle errors and rollback transaction
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validate recharge amount
    IF p_amount <= 0 OR p_amount IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Recharge amount must be greater than zero';
    END IF;

    -- Check whether plan exists
    SELECT COUNT(*)
    INTO v_plan_count
    FROM plans
    WHERE plan_id = p_plan_id;

    IF v_plan_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid plan ID';
    END IF;

    -- Check whether subscriber exists and is prepaid
    SELECT COUNT(*)
    INTO v_subscriber_count
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id
    AND subscriber_type = 'PREPAID';

    IF v_subscriber_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid or non-prepaid subscriber';
    END IF;

    -- Start transaction
    START TRANSACTION;

    -- Update subscriber balance and plan
    UPDATE subscribers
    SET balance = balance + p_amount,
        plan_id = p_plan_id,
        last_recharge_date = CURDATE()
    WHERE subscriber_id = p_subscriber_id;

    -- Insert recharge history
    INSERT INTO recharge_history
    (subscriber_id, plan_id, recharge_amount)
    VALUES
    (p_subscriber_id, p_plan_id, p_amount);

    -- Get updated balance
    SELECT balance
    INTO p_new_balance
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id;

    -- Save transaction
    COMMIT;

END //

DELIMITER ;

SET @new_balance = 0;

CALL sp_recharge(101, 2, 199, @new_balance);

SELECT @new_balance AS New_Balance;

--verify updated balance
SELECT *
FROM subscribers
WHERE subscriber_id = 101;

--verify reacharge history
SELECT *
FROM recharge_history
WHERE subscriber_id = 101;

-- test validation
SET @new_balance = 0;

CALL sp_recharge(101, 2, -100, @new_balance);
CALL sp_recharge(101, 99, 100, @new_balance);