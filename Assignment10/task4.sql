-- TASK 4: RISKS OF TRIGGERS AND EXAMPLES

-- RISK 1: HIDDEN LOGIC
-- The AFTER UPDATE trigger automatically inserts records
-- into price_audit without the user directly executing INSERT.

UPDATE product_price
SET selling_price = 600
WHERE product_id = 2;

-- The audit entry is created automatically.
SELECT *
FROM price_audit
WHERE product_id = 2;


-- RISK 2: CASCADING EFFECTS
-- One trigger inserts into another table.
-- Another trigger automatically inserts into a third table.

CREATE TABLE price_notification (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    message VARCHAR(200)
);

CREATE TABLE notification_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    notification_id INT,
    log_message VARCHAR(200)
);


-- Trigger 1: Creates a notification when audit data is inserted

DELIMITER //

CREATE TRIGGER after_audit_insert
AFTER INSERT ON price_audit
FOR EACH ROW
BEGIN
    INSERT INTO price_notification
    (product_id, message)
    VALUES
    (NEW.product_id, 'Product price has been changed');
END //


-- Trigger 2: Creates a log when a notification is inserted

CREATE TRIGGER after_notification_insert
AFTER INSERT ON price_notification
FOR EACH ROW
BEGIN
    INSERT INTO notification_log
    (notification_id, log_message)
    VALUES
    (NEW.notification_id, 'Notification created automatically');
END //

DELIMITER ;


-- TEST CASCADING EFFECTS

UPDATE product_price
SET selling_price = 650
WHERE product_id = 2;


-- VIEW NOTIFICATIONS

SELECT * FROM price_notification;
