DELIMITER //

CREATE TRIGGER before_price_update
BEFORE UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NEW.selling_price < NEW.cost_price THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Selling price cannot be below cost price';

    END IF;
END //

DELIMITER ;

UPDATE product_price
SET selling_price = 35000
WHERE product_id = 1;

-- valid input
UPDATE product_price
SET selling_price = 48000
WHERE product_id = 1;
