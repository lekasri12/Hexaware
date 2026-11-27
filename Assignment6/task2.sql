-- 1. Create Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    dob DATE
);

-- 2. Create Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50)
);

-- 3. Create Agents table
CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(50)
);

-- 4. Create Policies table
CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30),
    customer_id INT,
    product_id INT,
    agent_id INT,
    start_date DATE,
    end_date DATE,
    premium DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

-- 5. Create Claims table
CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(10,2),
    claim_date DATE,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

-- 6. Insert Customers
INSERT INTO customers VALUES
(101, 'Amit', '1995-05-12'),
(102, 'Neha', '1998-08-20'),
(103, 'Ravi', '1990-03-15'),
(104, 'Priya', '1996-11-25'),
(105, 'Arun', '1992-07-10');

-- 7. Insert Products
INSERT INTO products VALUES
(1, 'Health Insurance'),
(2, 'Life Insurance'),
(3, 'Car Insurance'),
(4, 'Home Insurance'),
(5, 'Travel Insurance');

-- 8. Insert Agents
INSERT INTO agents VALUES
(201, 'Rahul'),
(202, 'Sneha'),
(203, 'Kiran'),
(204, 'Anjali'),
(205, 'Vijay');

-- 9. Insert Policies
INSERT INTO policies VALUES
(301, 'POL1001', 101, 1, 201, '2025-01-01', '2026-01-01', 12000.00, 'Active'),
(302, 'POL1002', 102, 2, 202, '2025-02-01', '2026-02-01', 15000.00, 'Active'),
(303, 'POL1003', 103, 3, 203, '2025-03-01', '2026-03-01', 10000.00, 'Expired'),
(304, 'POL1004', 104, 4, 204, '2025-04-01', '2026-04-01', 18000.00, 'Active'),
(305, 'POL1005', 105, 5, 205, '2025-05-01', '2026-05-01', 8000.00, 'Pending');

-- 10. Insert Claims
INSERT INTO claims VALUES
(401, 301, 5000.00, '2025-06-10'),
(402, 302, 7000.00, '2025-07-15'),
(403, 303, 3000.00, '2025-08-20'),
(404, 304, 9000.00, '2025-09-05'),
(405, 305, 2000.00, '2025-10-12');

-- 11. Display all records
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM agents;
SELECT * FROM policies;
SELECT * FROM claims;