USE bank_transfer_db;
-- PART 1: AUTOCOMMIT

SET AUTOCOMMIT = 1;

SELECT @@autocommit AS autocommit_status;

UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 103;

SELECT account_id, balance
FROM bank_accounts
WHERE account_id = 103;

UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 103;




SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

START TRANSACTION;

SELECT balance AS first_read
FROM bank_accounts
WHERE account_id = 103;

-- Simulating another session's update
CREATE TEMPORARY TABLE temp_account_test AS
SELECT account_id, balance
FROM bank_accounts
WHERE account_id = 103;

UPDATE temp_account_test
SET balance = balance + 200
WHERE account_id = 103;

SELECT balance AS second_read
FROM bank_accounts
WHERE account_id = 103;

COMMIT;

DROP TEMPORARY TABLE temp_account_test;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT balance AS first_read
FROM bank_accounts
WHERE account_id = 103;

-- Simulating another session's update
CREATE TEMPORARY TABLE temp_account_test2 AS
SELECT account_id, balance
FROM bank_accounts
WHERE account_id = 103;

UPDATE temp_account_test2
SET balance = balance + 200
WHERE account_id = 103;

SELECT balance AS second_read
FROM bank_accounts
WHERE account_id = 103;

COMMIT;

DROP TEMPORARY TABLE temp_account_test2;


SELECT *
FROM bank_accounts;