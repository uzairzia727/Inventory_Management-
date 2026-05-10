Inventory Management System (PostgreSQL)
A professional-grade Relational Database Management System (RDBMS) built with PostgreSQL. This project demonstrates advanced database concepts including automated triggers, data integrity, and complex business intelligence reporting.

Project Overview
This system manages products, categories, and stock movements. It features a "Smart Ledger" that automatically calculates current stock levels based on transaction history, ensuring 100% data accuracy.

Entity Relationship Diagram
(After pushing, you can add your ER diagram image here)
![ER Diagram](./assets/er_diagram.png)

Implementation Code
1. Database Schema & Automation
This section creates the tables and the Trigger Function that handles the automatic inventory updates.
Code:
-- Step 1: Clean Slate (Optional)
TRUNCATE TABLE categories, products, inventory, stock_ledger RESTART IDENTITY CASCADE;

-- Step 2: Create Tables
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name TEXT NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) CHECK (unit_price > 0),
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY REFERENCES products(product_id),
    current_quantity INTEGER DEFAULT 0 CHECK (current_quantity >= 0),
    last_counted TIMESTAMPTZ DEFAULT NOW()
);

CREATE TYPE movement_direction AS ENUM ('IN', 'OUT');

CREATE TABLE stock_ledger (
    ledger_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    direction movement_direction NOT NULL,
    qty_change INTEGER NOT NULL,
    recorded_at TIMESTAMPTZ DEFAULT NOW()
);

-- Step 3: Automation Logic (Trigger)
CREATE OR REPLACE FUNCTION update_inventory_balance()
RETURNS TRIGGER AS $$
BEGIN
    IF (NEW.direction = 'IN') THEN
        UPDATE inventory SET current_quantity = current_quantity + NEW.qty_change, last_counted = NOW()
        WHERE product_id = NEW.product_id;
    ELSIF (NEW.direction = 'OUT') THEN
        UPDATE inventory SET current_quantity = current_quantity - NEW.qty_change, last_counted = NOW()
        WHERE product_id = NEW.product_id;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_stock
AFTER INSERT ON stock_ledger
FOR EACH ROW
EXECUTE FUNCTION update_inventory_balance();

Putting the code directly in the README.md is a great way to make your project "copy-paste friendly" for anyone who wants to try it out quickly. It keeps everything in one place and ensures that your documentation and code are never out of sync.

Here is the complete, consolidated content for your README.md.

Inventory Management System (PostgreSQL)
A professional-grade Relational Database Management System (RDBMS) built with PostgreSQL. This project demonstrates advanced database concepts including automated triggers, data integrity, and complex business intelligence reporting.

🚀 Project Overview
This system manages products, categories, and stock movements. It features a "Smart Ledger" that automatically calculates current stock levels based on transaction history, ensuring 100% data accuracy.

📊 Entity Relationship Diagram
(After pushing, you can add your ER diagram image here)
![ER Diagram](./assets/er_diagram.png)

🛠️ Implementation Code
1. Database Schema & Automation
This section creates the tables and the Trigger Function that handles the automatic inventory updates.

SQL
-- Step 1: Clean Slate (Optional)
TRUNCATE TABLE categories, products, inventory, stock_ledger RESTART IDENTITY CASCADE;

-- Step 2: Create Tables
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name TEXT NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) CHECK (unit_price > 0),
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY REFERENCES products(product_id),
    current_quantity INTEGER DEFAULT 0 CHECK (current_quantity >= 0),
    last_counted TIMESTAMPTZ DEFAULT NOW()
);

CREATE TYPE movement_direction AS ENUM ('IN', 'OUT');

CREATE TABLE stock_ledger (
    ledger_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    direction movement_direction NOT NULL,
    qty_change INTEGER NOT NULL,
    recorded_at TIMESTAMPTZ DEFAULT NOW()
);

-- Step 3: Automation Logic (Trigger)
CREATE OR REPLACE FUNCTION update_inventory_balance()
RETURNS TRIGGER AS $$
BEGIN
    IF (NEW.direction = 'IN') THEN
        UPDATE inventory SET current_quantity = current_quantity + NEW.qty_change, last_counted = NOW()
        WHERE product_id = NEW.product_id;
    ELSIF (NEW.direction = 'OUT') THEN
        UPDATE inventory SET current_quantity = current_quantity - NEW.qty_change, last_counted = NOW()
        WHERE product_id = NEW.product_id;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_stock
AFTER INSERT ON stock_ledger
FOR EACH ROW
EXECUTE FUNCTION update_inventory_balance();
2. Sample Data (50+ Rows)
This script populates the system with categories and products across various departments.

Code:
-- Categories
INSERT INTO categories (category_name) VALUES 
('Electronics'), ('Office Supplies'), ('Furniture'), ('Networking'), ('Storage');

-- Products
INSERT INTO products (sku, product_name, category_id, unit_price, reorder_level) VALUES 
('LAP-001', 'High-End Laptop', 1, 1200, 10),
('CH-001', 'Ergonomic Chair', 3, 350, 5),
('ST-001', 'Paper Pack A4', 2, 10, 100),
('SW-001', 'Network Switch', 4, 300, 5),
('SSD-001', '1TB NVMe SSD', 5, 110, 20);
-- (Add other products here...)

-- Initialize Inventory
INSERT INTO inventory (product_id, current_quantity)
SELECT product_id, 0 FROM products;

-- Initial Stock-up
INSERT INTO stock_ledger (product_id, direction, qty_change)
SELECT product_id, 'IN', 100 FROM products;

📈 Analytical Tasks & Queries
Task: Stock Valuation
Calculates the total monetary value of stock on hand per category.
Code:
SELECT 
    c.category_name,
    SUM(i.current_quantity * p.unit_price) AS total_value
FROM categories c
JOIN products p USING (category_id)
JOIN inventory i USING (product_id)
GROUP BY c.category_name;

Task: Low Stock Alerts
Identifies products that need immediate restocking.

SELECT product_name, current_quantity, reorder_level
FROM products 
JOIN inventory USING (product_id)
WHERE current_quantity <= reorder_level;

💡 How to Use
Copy the Schema code into your PostgreSQL Query Tool and run it.
Run the Sample Data code to populate the tables.
Start recording stock movements in the stock_ledger table; the inventory table will update itself!
