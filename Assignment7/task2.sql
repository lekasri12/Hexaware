--co-relation check
USE BankLoanDB;

WITH customer_exposure AS (
    SELECT
        c.customer_id,
        c.customer_name,
        l.branch_id,
        SUM(l.loan_amount) AS total_exposure
    FROM customers c
    INNER JOIN loans l
        ON c.customer_id = l.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name,
        l.branch_id
)

SELECT
    ce.customer_id,
    ce.customer_name,
    b.branch_name,
    ce.total_exposure
FROM customer_exposure ce
INNER JOIN branches b
    ON ce.branch_id = b.branch_id
WHERE ce.total_exposure > (
    SELECT AVG(ce2.total_exposure)
    FROM customer_exposure ce2
    WHERE ce2.branch_id = ce.branch_id
);

--uncorelated subquery
WITH customer_exposure AS (
    SELECT
        c.customer_id,
        c.customer_name,
        l.branch_id,
        SUM(l.loan_amount) AS total_exposure
    FROM customers c
    INNER JOIN loans l
        ON c.customer_id = l.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name,
        l.branch_id
),

branch_average AS (
    SELECT
        branch_id,
        AVG(total_exposure) AS average_exposure
    FROM customer_exposure
    GROUP BY branch_id
)

SELECT
    ce.customer_id,
    ce.customer_name,
    b.branch_name,
    ce.total_exposure,
    ba.average_exposure
FROM customer_exposure ce
INNER JOIN branch_average ba
    ON ce.branch_id = ba.branch_id
INNER JOIN branches b
    ON ce.branch_id = b.branch_id
WHERE ce.total_exposure > ba.average_exposure;