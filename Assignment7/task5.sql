--inner join
SELECT c.customer_name, l.loan_amount
FROM customers c
INNER JOIN loans l
ON c.customer_id = l.customer_id;

--left join
SELECT b.branch_name
FROM branches b
LEFT JOIN loans l
ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

--self join
SELECT
    g.customer_name AS guarantor,
    b.customer_name AS borrower
FROM loans l
INNER JOIN customers g
ON l.guarantor_id = g.customer_id
INNER JOIN customers b
ON l.customer_id = b.customer_id
WHERE g.customer_id <> b.customer_id;

--corelated subquery
SELECT
    ce.customer_id,
    ce.customer_name,
    ce.total_exposure
FROM (
    SELECT
        c.customer_id,
        c.customer_name,
        l.branch_id,
        SUM(l.loan_amount) AS total_exposure
    FROM customers c
    INNER JOIN loans l
    ON c.customer_id = l.customer_id
    GROUP BY c.customer_id, c.customer_name, l.branch_id
) ce
WHERE ce.total_exposure > (
    SELECT AVG(ce2.total_exposure)
    FROM (
        SELECT
            customer_id,
            branch_id,
            SUM(loan_amount) AS total_exposure
        FROM loans
        GROUP BY customer_id, branch_id
    ) ce2
    WHERE ce2.branch_id = ce.branch_id
);

--uncorelated subquery
SELECT *
FROM loans
WHERE loan_amount > (
    SELECT AVG(loan_amount)
    FROM loans
);

--exist and non exist
SELECT *
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
);

SELECT *
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
);

--nested subquery
SELECT
    branch_id,
    MAX(loan_amount) AS highest_loan
FROM loans
GROUP BY branch_id
HAVING MAX(loan_amount) > (
    SELECT AVG(branch_max)
    FROM (
        SELECT MAX(loan_amount) AS branch_max
        FROM loans
        GROUP BY branch_id
    ) AS branch_average
);