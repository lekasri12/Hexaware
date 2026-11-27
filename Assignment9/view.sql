USE TelecomDB;

CREATE OR REPLACE VIEW vw_prepaid_subscribers AS
SELECT
    subscriber_id,
    subscriber_name,
    subscriber_type,
    balance,
    plan_id,
    last_recharge_date
FROM subscribers
WHERE subscriber_type = 'PREPAID';

--diaplay
SELECT * FROM vw_prepaid_subscribers;

--view2
CREATE OR REPLACE VIEW vw_recharge_summary AS
SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    COUNT(r.recharge_id) AS total_recharges,
    SUM(r.recharge_amount) AS total_recharge_amount,
    MAX(r.recharge_date) AS last_recharge
FROM subscribers s
INNER JOIN recharge_history r
    ON s.subscriber_id = r.subscriber_id
INNER JOIN plans p
    ON r.plan_id = p.plan_id
WHERE s.subscriber_type = 'PREPAID'
GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name;

--display
SELECT * FROM vw_recharge_summary;

--verify 
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
