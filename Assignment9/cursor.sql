USE TelecomDB;

DELIMITER //

CREATE PROCEDURE sp_notify_low_balance_cursor()
BEGIN
    DECLARE v_subscriber_id INT;
    DECLARE v_done INT DEFAULT 0;

    -- Declare cursor
    DECLARE subscriber_cursor CURSOR FOR
        SELECT subscriber_id
        FROM subscribers
        WHERE subscriber_type = 'PREPAID'
        AND balance < 50;

    -- Handle end of records
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    -- Open cursor
    OPEN subscriber_cursor;

    read_loop: LOOP

        -- Fetch subscriber ID
        FETCH subscriber_cursor
        INTO v_subscriber_id;

        -- Check whether records are finished
        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Insert notification
        INSERT INTO notifications
        (subscriber_id, message)
        VALUES
        (
            v_subscriber_id,
            'Your prepaid balance is below 50. Please recharge.'
        );

    END LOOP;

    -- Close cursor
    CLOSE subscriber_cursor;

END //

DELIMITER ;

CALL sp_notify_low_balance_cursor();
-- display
SELECT * FROM notifications;

-- Insert notifications using SELECT
DELETE FROM notifications;

INSERT INTO notifications
(subscriber_id, message)
SELECT
    subscriber_id,
    'Your prepaid balance is below 50. Please recharge.'
FROM subscribers
WHERE subscriber_type = 'PREPAID'
AND balance < 50;
SELECT * FROM notifications;

-- Cursor execution time
DELETE FROM notifications;

SET @start_time = NOW(6);

CALL sp_notify_low_balance_cursor();

SET @end_time = NOW(6);

SELECT
    'CURSOR' AS Method,
    TIMESTAMPDIFF(
        MICROSECOND,
        @start_time,
        @end_time
    ) AS Execution_Time_Microseconds;

-- INSERT SELECT execution time
DELETE FROM notifications;

SET @start_time = NOW(6);

INSERT INTO notifications
(subscriber_id, message)
SELECT
    subscriber_id,
    'Your prepaid balance is below 50. Please recharge.'
FROM subscribers
WHERE subscriber_type = 'PREPAID'
AND balance < 50;

SET @end_time = NOW(6);

SELECT
    'INSERT SELECT' AS Method,
    TIMESTAMPDIFF(
        MICROSECOND,
        @start_time,
        @end_time
    ) AS Execution_Time_Microseconds;

CALL sp_recharge_error_demo(103, 100);
CALL sp_recharge_error_demo(103, -100);
CALL sp_recharge_error_demo(999, 100);