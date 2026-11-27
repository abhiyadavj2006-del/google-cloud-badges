-- Sample source schema for the MySQL -> Cloud SQL migration lab.
-- A small orders database, migrated with Database Migration Service.

CREATE DATABASE IF NOT EXISTS shop;
USE shop;

CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  total DECIMAL(10, 2) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

INSERT INTO customers (name, email) VALUES
  ('Asha Verma', 'asha@example.com'),
  ('Rohan Gupta', 'rohan@example.com');

INSERT INTO orders (customer_id, total, status) VALUES
  (1, 1499.00, 'completed'),
  (2, 299.00, 'pending');
