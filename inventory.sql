-- SQL Inventory Database
-- Created by Rolando Gonzalez

-- Create suppliers table
CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    supplier_name VARCHAR(100),
    country VARCHAR(100),
    contact_email VARCHAR(100)
);

-- Create products table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100),
    brand VARCHAR(100),
    category VARCHAR(100),
    supplier_id INTEGER,
    unit_price DECIMAL(10, 2),
    inventory_quantity INTEGER,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Create customers table
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(100),
    company VARCHAR(100),
    email VARCHAR(100),
    customer_type VARCHAR(50)
);

-- Create orders table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_id INTEGER,
    order_quantity INTEGER,
    order_date DATE,
    order_status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert suppliers
INSERT INTO suppliers VALUES
(1, 'Camino de Anibal', 'Spain', 'info@camino.com'),
(2, 'iChoc', 'Germany', 'sales@ichoc.com'),
(3, 'Sel des Alpes', 'Switzerland', 'contact@seldesalpes.com');

-- Insert products
INSERT INTO products VALUES
(1, 'Organic Olive Oil', 'Camino de Anibal', 'Olive Oil', 1, 18.99, 42),
(2, 'Vegan Chocolate Bar', 'iChoc', 'Chocolate', 2, 4.99, 8),
(3, 'Fine Alpine Salt', 'Sel des Alpes', 'Salt', 3, 6.49, 0),
(4, 'Picual Olive Oil', 'Camino de Anibal', 'Olive Oil', 1, 17.99, 24);

-- Insert customers
INSERT INTO customers VALUES
(1, 'Maria Lopez', 'Fresh Market Group', 'maria@example.com', 'Retailer'),
(2, 'James Carter', 'Retail Partners Inc.', 'james@example.com', 'Distributor'),
(3, 'Sofia Ramirez', 'Miami Gourmet Foods', 'sofia@example.com', 'Retailer');

-- Insert orders
INSERT INTO orders VALUES
(1, 1, 1, 12, '2026-06-01', 'Completed'),
(2, 2, 2, 24, '2026-06-05', 'Pending'),
(3, 3, 4, 10, '2026-06-10', 'Completed');

-- View all products
SELECT * FROM products;

-- View low inventory products
SELECT product_name, brand, inventory_quantity
FROM products
WHERE inventory_quantity <= 10;

-- View out of stock products
SELECT product_name, brand, inventory_quantity
FROM products
WHERE inventory_quantity = 0;

-- Join products with suppliers
SELECT
    products.product_name,
    products.brand,
    suppliers.supplier_name,
    suppliers.country
FROM products
JOIN suppliers
ON products.supplier_id = suppliers.supplier_id;

-- Join orders with customers and products
SELECT
    orders.order_id,
    customers.customer_name,
    customers.company,
    products.product_name,
    orders.order_quantity,
    orders.order_status
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id;

-- Calculate total order value
SELECT
    orders.order_id,
    customers.company,
    products.product_name,
    orders.order_quantity,
    products.unit_price,
    orders.order_quantity * products.unit_price AS total_order_value
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id;

-- Inventory value by category
SELECT
    category,
    SUM(inventory_quantity) AS total_units,
    SUM(inventory_quantity * unit_price) AS total_inventory_value
FROM products
GROUP BY category;

-- Update inventory after shipment
UPDATE products
SET inventory_quantity = inventory_quantity - 5
WHERE product_id = 1;

-- Delete cancelled order example
DELETE FROM orders
WHERE order_status = 'Cancelled';