--creation
CREATE DATABASE TelecomDB;

USE TelecomDB;

-- 1. Create plans table
CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    validity_days INT,
    plan_amount DECIMAL(10,2)
);

-- 2. Create subscribers table
CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(50),
    phone_number VARCHAR(15),
    subscriber_type VARCHAR(20),
    balance DECIMAL(10,2),
    plan_id INT,
    last_recharge_date DATE,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

-- 3. Create recharge history table
CREATE TABLE recharge_history (
    recharge_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT,
    plan_id INT,
    recharge_amount DECIMAL(10,2),
    recharge_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

-- 4. Create notifications table
CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT,
    message VARCHAR(255),
    notification_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

--insertion
USE TelecomDB;

-- Insert plans
INSERT INTO plans VALUES
(1, 'Basic Plan', 28, 99),
(2, 'Standard Plan', 56, 199),
(3, 'Premium Plan', 84, 399),
(4, 'Unlimited Plan', 90, 599);

-- Insert subscribers
INSERT INTO subscribers VALUES
(101, 'Arun', '9876543210', 'PREPAID', 25, 1, '2026-11-10'),
(102, 'Priya', '9876543211', 'PREPAID', 150, 2, '2026-11-15'),
(103, 'Karthik', '9876543212', 'PREPAID', 10, 1, '2026-11-01'),
(104, 'Divya', '9876543213', 'POSTPAID', 500, 3, '2026-11-18'),
(105, 'Rahul', '9876543214', 'PREPAID', 40, 3, '2026-10-20'),
(106, 'Sneha', '9876543215', 'POSTPAID', 700, 4, '2026-11-19'),
(107, 'Vijay', '9876543216', 'PREPAID', 5, 1, '2026-10-25'),
(108, 'Meena', '9876543217', 'PREPAID', 200, 2, '2026-11-20');

-- Insert recharge history
INSERT INTO recharge_history
(subscriber_id, plan_id, recharge_amount)
VALUES
(101, 1, 99),
(102, 2, 199),
(103, 1, 99),
(104, 3, 399),
(105, 3, 399),
(106, 4, 599),
(107, 1, 99),
(108, 2, 199);

--verify
SHOW TABLES;

SELECT * FROM plans;

SELECT * FROM subscribers;

SELECT * FROM recharge_history;

SELECT * FROM notifications;