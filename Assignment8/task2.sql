SELECT * FROM bank_accounts;
START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 101;

SELECT * FROM bank_accounts
WHERE account_id = 101;

INSERT INTO table_that_does_not_exist
VALUES (1);
ROLLBACK;
SELECT * FROM bank_accounts;