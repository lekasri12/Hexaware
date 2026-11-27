DELIMITER //

CREATE TRIGGER after_price_update
AFTER UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF OLD.selling_price <> NEW.selling_price THEN

        INSERT INTO price_audit
        (product_id, old_price, new_price, changed_by, changed_at)

        VALUES
        (NEW.product_id,
         OLD.selling_price,
         NEW.selling_price,
         CURRENT_USER(),
         NOW());

    END IF;
END //

DELIMITER ;

SELECT * FROM product_price;
SELECT * FROM price_audit;