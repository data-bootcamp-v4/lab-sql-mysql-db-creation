USE lab_mysql;

SHOW CREATE TABLE invoices;

SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'lab_mysql'
    AND TABLE_NAME = 'invoices'
    AND REFERENCED_TABLE_NAME IS NOT NULL;
    
SHOW TABLES;

SELECT * FROM cars;

SELECT * FROM customers;

SELECT * FROM salespersons;

SELECT * FROM invoices;

-- Verify relationships between all four tables
SELECT
    invoices.invoice_number,
    invoices.date,
    cars.manufacturer,
    cars.model,
    customers.cust_name,
    salespersons.name AS salesperson,
    salespersons.store
FROM invoices
INNER JOIN cars
    ON invoices.car = cars.id
INNER JOIN customers
    ON invoices.customer = customers.id
INNER JOIN salespersons
    ON invoices.salesperson = salespersons.id
ORDER BY invoices.id;

SELECT id, cust_name, cust_email
FROM customers
ORDER BY id;

-- Identify duplicated VINs
SELECT vin, COUNT(*) AS duplicate_count
FROM cars
GROUP BY vin
HAVING COUNT(*) > 1;

-- Display cars with the duplicated VIN
SELECT *
FROM cars
WHERE vin = 'DAM41UDN3CHU2WVF6';

-- Check whether duplicated cars are referenced in invoices
SELECT *
FROM invoices
WHERE car IN (5, 6);

-- Verify the remaining car records
SELECT * FROM cars
ORDER BY id;

-- Verify that no duplicated VINs remain
SELECT vin, COUNT(*) AS duplicate_count
FROM cars
GROUP BY vin
HAVING COUNT(*) > 1;