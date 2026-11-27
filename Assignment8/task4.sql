WITH transaction_history AS (
    SELECT
        from_account AS account_id,
        transaction_id,
        transaction_date,
        amount,
        -amount AS change_amount
    FROM bank_transactions
    WHERE transaction_status = 'SUCCESS'

    UNION ALL

    SELECT
        to_account AS account_id,
        transaction_id,
        transaction_date,
        amount,
        amount AS change_amount
    FROM bank_transactions
    WHERE transaction_status = 'SUCCESS'
),

ordered_transactions AS (
    SELECT
        account_id,
        transaction_id,
        transaction_date,
        amount,
        change_amount,

        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS transaction_number,

        SUM(change_amount) OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS total_change

    FROM transaction_history
),

account_history AS (
    SELECT
        account_id,
        transaction_id,
        transaction_date,
        amount,
        transaction_number,

        CASE
            WHEN account_id = 101 THEN 10000
            WHEN account_id = 102 THEN 5000
            WHEN account_id = 103 THEN 3000
        END + total_change AS current_balance

    FROM ordered_transactions
)

SELECT
    account_id,
    transaction_id,
    transaction_number,
    amount,
    current_balance,

    LAG(current_balance) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
    ) AS previous_balance,

    transaction_date

FROM account_history
ORDER BY account_id, transaction_number;
