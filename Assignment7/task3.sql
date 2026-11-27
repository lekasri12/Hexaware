USE BankLoanDB;

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM loans l
    INNER JOIN repayments r
        ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
    AND r.payment_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
    AND r.payment_date <= CURDATE()
);