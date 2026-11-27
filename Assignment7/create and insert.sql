CREATE DATABASE BankLoanDB;

USE BankLoanDB;

-- 1. Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(50)
);

-- 2. Branches table
CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    city VARCHAR(50)
);

-- 3. Loans table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    loan_amount DECIMAL(12,2),
    loan_status VARCHAR(20),
    guarantor_id INT,

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    FOREIGN KEY (guarantor_id) REFERENCES customers(customer_id)
);

-- 4. Repayments table
CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    installment_no INT,
    due_date DATE,
    payment_date DATE,
    amount_paid DECIMAL(10,2),
    repayment_status VARCHAR(20),

    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

--insert
USE BankLoanDB;

-- 1. Insert customers
INSERT INTO customers VALUES
(1, 'Arun', '9876543210', 'Chennai'),
(2, 'Priya', '9876543211', 'Vellore'),
(3, 'Karthik', '9876543212', 'Ranipet'),
(4, 'Divya', '9876543213', 'Chennai'),
(5, 'Rahul', '9876543214', 'Bangalore'),
(6, 'Sneha', '9876543215', 'Vellore'),
(7, 'Vijay', '9876543216', 'Chennai'),
(8, 'Meena', '9876543217', 'Ranipet'),
(9, 'Ajay', '9876543218', 'Bangalore'),
(10, 'Nisha', '9876543219', 'Chennai');


-- 2. Insert branches
INSERT INTO branches VALUES
(101, 'Chennai Main Branch', 'Chennai'),
(102, 'Vellore Branch', 'Vellore'),
(103, 'Bangalore Branch', 'Bangalore'),
(104, 'Ranipet Branch', 'Ranipet');


-- 3. Insert loans
INSERT INTO loans VALUES
(1001, 1, 101, 500000, 'ACTIVE', 2),
(1002, 2, 102, 300000, 'ACTIVE', 3),
(1003, 3, 101, 450000, 'ACTIVE', 1),
(1004, 1, 102, 200000, 'ACTIVE', 4),
(1005, 4, 103, 600000, 'CLOSED', 2),
(1006, 5, 103, 750000, 'ACTIVE', 6),
(1007, 6, 101, 250000, 'ACTIVE', 5),
(1008, 7, 102, 350000, 'ACTIVE', 1),
(1009, 9, 103, 400000, 'ACTIVE', 10),
(1010, 10, 101, 550000, 'ACTIVE', 9);


-- 4. Insert repayments
INSERT INTO repayments VALUES
(1, 1001, 1, '2026-05-01', NULL, 0, 'UNPAID'),
(2, 1001, 2, '2026-06-01', NULL, 0, 'UNPAID'),
(3, 1001, 3, '2026-07-01', NULL, 0, 'UNPAID'),
(4, 1001, 4, '2026-08-01', NULL, 0, 'UNPAID'),

(5, 1002, 1, '2026-10-01', '2026-10-01', 10000, 'PAID'),
(6, 1002, 2, '2026-11-01', '2026-11-01', 10000, 'PAID'),

(7, 1003, 1, '2026-09-01', '2026-09-01', 15000, 'PAID'),
(8, 1003, 2, '2026-10-01', '2026-10-01', 15000, 'PAID'),

(9, 1004, 1, '2026-10-01', '2026-10-01', 8000, 'PAID'),

(10, 1005, 1, '2026-09-01', '2026-09-01', 20000, 'PAID'),

(11, 1006, 1, '2026-10-01', '2026-10-01', 25000, 'PAID'),

(12, 1007, 1, '2026-11-01', '2026-11-01', 9000, 'PAID'),

(13, 1008, 1, '2026-11-01', NULL, 0, 'UNPAID'),

(14, 1009, 1, '2026-10-01', '2026-10-01', 12000, 'PAID'),

(15, 1010, 1, '2026-11-01', NULL, 0, 'UNPAID');

--verify
SELECT * FROM customers;

SELECT * FROM branches;

SELECT * FROM loans;

SELECT * FROM repayments;

--connection check
SELECT
    l.loan_id,
    c.customer_name,
    b.branch_name,
    l.loan_amount,
    l.loan_status
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN branches b
    ON l.branch_id = b.branch_id;