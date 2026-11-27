--task1
SELECT 
    l.loan_id,
    c.customer_name,
    COUNT(r.repayment_id) AS overdue_installments
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN repayments r
    ON l.loan_id = r.loan_id
WHERE r.due_date < CURDATE()
AND r.repayment_status = 'UNPAID'
GROUP BY l.loan_id, c.customer_name
HAVING COUNT(r.repayment_id) > 3;

--task2
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS total_branches
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

--task3
SELECT DISTINCT
    g.customer_id AS guarantor_id,
    g.customer_name AS guarantor_name,
    b.customer_id AS borrower_id,
    b.customer_name AS borrower_name
FROM loans l
INNER JOIN customers g
    ON l.guarantor_id = g.customer_id
INNER JOIN loans bl
    ON g.customer_id = bl.customer_id
INNER JOIN customers b
    ON bl.customer_id = b.customer_id;

--task4
SELECT DISTINCT
    g.customer_id AS guarantor_id,
    g.customer_name AS guarantor_name,
    b.customer_id AS borrower_id,
    b.customer_name AS borrower_name
FROM loans l
INNER JOIN customers g
    ON l.guarantor_id = g.customer_id
INNER JOIN loans bl
    ON g.customer_id = bl.customer_id
INNER JOIN customers b
    ON bl.customer_id = b.customer_id;

--task5
SELECT
    b.branch_id,
    b.branch_name
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

--task6
SELECT
    c.customer_id,
    c.customer_name,
    SUM(l.loan_amount) AS total_loan_amount
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name;

--task7
SELECT
    b.branch_id,
    b.branch_name,
    SUM(l.loan_amount) AS total_loan_amount
FROM branches b
INNER JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name;

--task8
SELECT
    loan_id,
    customer_id,
    branch_id,
    loan_amount,
    loan_status
FROM loans
WHERE loan_status = 'ACTIVE';

--task9
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL;

--task10
SELECT
    c.customer_id,
    c.customer_name,
    SUM(l.loan_amount) AS total_loan_amount
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_loan_amount DESC
LIMIT 5;
