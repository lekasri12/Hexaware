CREATE TABLE IF NOT EXISTS bank_fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    fee_amount DECIMAL(12,2),
    fee_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

START TRANSACTION;

-- Transfer ₹1,000 from account 101 to account 102
UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 101;

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_id = 102;

-- Record the transfer
INSERT INTO bank_transactions
(from_account, to_account, amount, transaction_status)
VALUES
(101, 102, 1000, 'SUCCESS');

-- Save the current transaction point
SAVEPOINT transfer_completed;

-- Deduct ₹100 fee from Arun
UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 101;

-- Record the fee
INSERT INTO bank_fees
(account_id, fee_amount)
VALUES
(101, 100);
ROLLBACK TO SAVEPOINT transfer_completed;
COMMIT;
SELECT * FROM bank_accounts;
SELECT * FROM bank_transactions;
SELECT * FROM bank_fees;
