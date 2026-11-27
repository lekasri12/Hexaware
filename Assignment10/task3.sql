-- TASK 3: SINGLE-ROW UPDATE

UPDATE product_price
SET selling_price = 550
WHERE product_id = 2;

-- CHECK SINGLE-ROW UPDATE

SELECT *
FROM product_price
WHERE product_id = 2;


-- TASK 3: MULTI-ROW UPDATE

UPDATE product_price
SET selling_price = selling_price + 100
WHERE product_id IN (3, 4, 5);


-- CHECK MULTI-ROW UPDATE

SELECT *
FROM product_price
WHERE product_id IN (3, 4, 5);


-- DISPLAY ALL AUDIT RECORDS

SELECT
    audit_id,
    product_id,
    old_price,
    new_price,
    changed_by,
    changed_at
FROM price_audit
ORDER BY audit_id;


-- COUNT THE NUMBER OF AUDIT RECORDS

SELECT COUNT(*) AS total_audit_records
FROM price_audit;
