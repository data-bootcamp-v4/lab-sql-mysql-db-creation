-- Select the database
USE lab_mysql;

-- Verify the database tables
SHOW TABLES;

-- Verify the car records
SELECT * FROM cars
ORDER BY id;

-- Verify the customer records
SELECT * FROM customers
ORDER BY id;

-- Verify the salesperson records
SELECT * FROM salespersons
ORDER BY id;

-- Verify the invoice records
SELECT * FROM invoices
ORDER BY id;

-- Verify the updated customer email addresses
SELECT id, cust_name, cust_email
FROM customers
ORDER BY id;

-- Verify that car ID 4 has been deleted
SELECT *
FROM cars
WHERE id = 4;

-- Identify any remaining duplicated VINs
SELECT vin, COUNT(*) AS duplicate_count
FROM cars
GROUP BY vin
HAVING COUNT(*) > 1;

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