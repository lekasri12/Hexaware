CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);

CREATE TABLE price_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP
);

INSERT INTO product_price VALUES
(1, 'Laptop', 40000, 45000),
(2, 'Mouse', 300, 500),
(3, 'Keyboard', 700, 1000),
(4, 'Monitor', 8000, 10000),
(5, 'Headphones', 1500, 2000);