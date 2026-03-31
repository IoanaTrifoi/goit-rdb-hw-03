-- Data Import Script for mydb_03 Database
USE mydb_03;

-- Disable foreign key checks temporarily for easier import
SET FOREIGN_KEY_CHECKS = 0;

-- Import Categories
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/categories.csv'
INTO TABLE categories
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, name, description);

-- Import Suppliers
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/suppliers.csv'
INTO TABLE suppliers
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, name, contact, address, city, postal_code, country, phone);

-- Import Shippers
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/shippers.csv'
INTO TABLE shippers
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, name, phone);

-- Import Customers
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, name, contact, address, city, postal_code, country);

-- Import Employees
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/employees.csv'
INTO TABLE employees
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(employee_id, last_name, first_name, birthdate, photo, notes);

-- Import Products
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, name, supplier_id, category_id, unit, price);

-- Import Orders
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, customer_id, employee_id, date, shipper_id);

-- Import Order Details
LOAD DATA LOCAL INFILE '/tmp/csv_dataset/order_details.csv'
INTO TABLE order_details
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, order_id, product_id, quantity);

-- -- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;