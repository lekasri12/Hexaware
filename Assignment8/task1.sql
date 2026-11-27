USE bank_transfer_db;

DROP PROCEDURE IF EXISTS transfer_funds;

DELIMITER //

CREATE PROCEDURE transfer_funds(
    IN p_from_account INT,
    IN p_to_account INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_from_balance DECIMAL(12,2);
    DECLARE v_from_status VARCHAR(20);
    DECLARE v_to_status VARCHAR(20);
    DECLARE v_count INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate amount
    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Amount must be greater than zero';
    END IF;

    -- Validate different accounts
    IF p_from_account = p_to_account THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Accounts must be different';
    END IF;

    -- Check whether both accounts exist
    SELECT COUNT(*)
    INTO v_count
    FROM bank_accounts
    WHERE account_id IN (p_from_account, p_to_account);

    IF v_count <> 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'One or both accounts do not exist';
    END IF;

    -- Lock and check source account
    SELECT balance, account_status
    INTO v_from_balance, v_from_status
    FROM bank_accounts
    WHERE account_id = p_from_account
    FOR UPDATE;

    -- Lock and check destination account
    SELECT account_status
    INTO v_to_status
    FROM bank_accounts
    WHERE account_id = p_to_account
    FOR UPDATE;

    -- Check both accounts are active
    IF v_from_status <> 'ACTIVE' OR v_to_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';
    END IF;

    -- Check sufficient balance
    IF v_from_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    -- Debit
    UPDATE bank_accounts
    SET balance = balance - p_amount
    WHERE account_id = p_from_account;

    -- Credit
    UPDATE bank_accounts
    SET balance = balance + p_amount
    WHERE account_id = p_to_account;

    -- Record transaction
    INSERT INTO bank_transactions
    (from_account, to_account, amount, transaction_status)
    VALUES
    (p_from_account, p_to_account, p_amount, 'SUCCESS');

    COMMIT;

END //

DELIMITER ;
CALL transfer_funds(101, 102, 2000);
CALL transfer_funds(101, 102, 20000);
CALL transfer_funds(101, 103, 500);
SELECT * FROM bank_accounts;
