USE TelecomDB;

DELIMITER //

CREATE FUNCTION fn_validity_days_left(
    p_subscriber_id INT
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_days_left INT;

    SELECT
        DATEDIFF(
            DATE_ADD(s.last_recharge_date,
                     INTERVAL p.validity_days DAY),
            CURDATE()
        )
    INTO v_days_left
    FROM subscribers s
    INNER JOIN plans p
        ON s.plan_id = p.plan_id
    WHERE s.subscriber_id = p_subscriber_id;

    RETURN v_days_left;

END //

DELIMITER ;
-- function in query
SELECT
    subscriber_id,
    subscriber_name,
    plan_id,
    last_recharge_date,
    fn_validity_days_left(subscriber_id)
        AS validity_days_left
FROM subscribers;

-- with less than 10 days
SELECT
    subscriber_id,
    subscriber_name,
    fn_validity_days_left(subscriber_id)
        AS validity_days_left
FROM subscribers
WHERE fn_validity_days_left(subscriber_id) BETWEEN 0 AND 10;

SELECT fn_validity_days_left(101)
AS remaining_validity_days;