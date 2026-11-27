CREATE DATABASE bank_transfer_db;

USE bank_transfer_db;

CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    balance DECIMAL(12,2),
    account_status VARCHAR(20)
);

CREATE TABLE bank_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    from_account INT,
    to_account INT,
    amount DECIMAL(12,2),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_status VARCHAR(20)
);
INSERT INTO bank_accounts
VALUES
(101, 'Arun', 10000.00, 'ACTIVE'),
(102, 'Priya', 5000.00, 'ACTIVE'),
(103, 'Kumar', 3000.00, 'INACTIVE');
SELECT * FROM bank_accounts;