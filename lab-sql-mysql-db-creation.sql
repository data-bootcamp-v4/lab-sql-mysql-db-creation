-- cars table stuctures 
CREATE TABLE cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) UNIQUE NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    year YEAR,
    color VARCHAR(50)
);
-- customers table structures 
CREATE TABLE customers (
    customer_auto_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20)
);
-- sales persons table stucture 
CREATE TABLE salespersons (
    salesperson_auto_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    store VARCHAR(100)
);
-- invoices table structure 
CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_number VARCHAR(30) UNIQUE NOT NULL,
    invoice_date DATE NOT NULL,
    car_id INT NOT NULL UNIQUE,
    customer_auto_id INT NOT NULL,
    salesperson_auto_id INT NOT NULL,

    FOREIGN KEY (car_id) REFERENCES cars(car_id),
    FOREIGN KEY (customer_auto_id)
        REFERENCES customers(customer_auto_id),
    FOREIGN KEY (salesperson_auto_id)
        REFERENCES salespersons(salesperson_auto_id)
);

-- CHALLENGE 2: CREATE DATABASE AND TABLES
-- Car Dealership Database

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS lab_mysql;

USE lab_mysql;


-- STEP 2: DROP TABLES IF THEY ALREADY EXIST

DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS salespersons;


-- STEP 3: CREATE CARS TABLE

CREATE TABLE cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL UNIQUE,
    manufacturer VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    year YEAR,
    color VARCHAR(50)
);


-- STEP 4: CREATE CUSTOMERS TABLE

CREATE TABLE customers (
    customer_auto_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20)
);


-- STEP 5: CREATE SALESPERSONS TABLE

CREATE TABLE salespersons (
    salesperson_auto_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    store VARCHAR(100)
);


-- STEP 6: CREATE INVOICES TABLE

CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_number VARCHAR(30) NOT NULL UNIQUE,
    invoice_date DATE NOT NULL,

    car_id INT NOT NULL UNIQUE,
    customer_auto_id INT NOT NULL,
    salesperson_auto_id INT NOT NULL,

    FOREIGN KEY (car_id)
        REFERENCES cars(car_id),

    FOREIGN KEY (customer_auto_id)
        REFERENCES customers(customer_auto_id),

    FOREIGN KEY (salesperson_auto_id)
        REFERENCES salespersons(salesperson_auto_id)
);


-- STEP 7: CHECK THE CREATED TABLES

SHOW TABLES;

-- CHALLENGE 3: DATABASE SEEDING
-- Car Dealership Database
-- =========================================

USE lab_mysql;

-- STEP 1: INSERT CARS

INSERT INTO cars
(car_id, VIN, manufacturer, model, year, color)
VALUES
(1, '3K096I98581DHSNUP', 'Volkswagen', 'Tiguan', 2019, 'Blue'),
(2, 'ZM8G7BEUQZ97IH46V', 'Peugeot', 'Rifter', 2019, 'Red'),
(3, 'RKXVNNIHLVVZOUB4M', 'Ford', 'Fusion', 2018, 'White'),
(4, 'HKNDGS7CU31E9Z7JW', 'Toyota', 'RAV4', 2018, 'Silver'),
(5, 'DAM41UDN3CHU2WVF6', 'Volvo', 'V60', 2019, 'Gray');


-- STEP 2: INSERT CUSTOMERS

INSERT INTO customers
(customer_auto_id, customer_id, name, phone, email,
 address, city, state, country, postal_code)
VALUES
(1, '10001', 'Pablo Picasso', '+34 636 17 63 82',
 NULL, 'Paseo de la Chopera, 14', 'Madrid',
 'Madrid', 'Spain', '28045'),

(2, '20001', 'Abraham Lincoln', '+1 305 907 7086',
 NULL, '120 SW 8th St', 'Miami',
 'Florida', 'United States', '33130'),

(3, '30001', 'Napoléon Bonaparte', '+33 1 79 75 40 00',
 NULL, '40 Rue du Colisée', 'Paris',
 'Île-de-France', 'France', '75008');


-- STEP 3: INSERT SALESPERSONS

INSERT INTO salespersons
(salesperson_auto_id, staff_id, name, store)
VALUES
(1, '00001', 'Petey Cruiser', 'Madrid'),
(2, '00002', 'Anna Sthesia', 'Barcelona'),
(3, '00003', 'Paul Molive', 'Berlin'),
(4, '00004', 'Gail Forcewind', 'Paris'),
(5, '00005', 'Paige Turner', 'Miami'),
(6, '00006', 'Bob Frapples', 'Mexico City'),
(7, '00007', 'Walter Melon', 'Amsterdam'),
(8, '00008', 'Shonda Leer', 'São Paulo');


-- STEP 4: INSERT INVOICES

INSERT INTO invoices
(invoice_id, invoice_number, invoice_date,
 car_id, customer_auto_id, salesperson_auto_id)
VALUES
(1, '852399038', '2018-08-22', 1, 1, 3),
(2, '731166526', '2018-12-31', 3, 3, 5),
(3, '271135104', '2019-01-22', 2, 2, 7);


-- STEP 5: DISPLAY ALL INSERTED DATA

SELECT * FROM cars;

SELECT * FROM customers;

SELECT * FROM salespersons;

SELECT * FROM invoices;

-- To verify the records, execute
USE lab_mysql;

SELECT * FROM cars;
SELECT * FROM customers;
SELECT * FROM salespersons;
SELECT * FROM invoices;

-- Bonus challenge

-- BONUS CHALLENGE: UPDATE CUSTOMER EMAILS


USE lab_mysql;

-- Disable safe update mode if necessary
SET SQL_SAFE_UPDATES = 0;

-- Update Pablo Picasso
UPDATE customers
SET email = 'ppicasso@gmail.com'
WHERE customer_id = '10001';

-- Update Abraham Lincoln
UPDATE customers
SET email = 'lincoln@us.gov'
WHERE customer_id = '20001';

-- Update Napoléon Bonaparte
UPDATE customers
SET email = 'hello@napoleon.me'
WHERE customer_id = '30001';

-- Display updated customer records
SELECT customer_id, name, email
FROM customers;


-- BONUS CHALLENGE: DELETE CAR RECORD


USE lab_mysql;

-- Check the car before deleting
SELECT * FROM cars
WHERE car_id = 4;

-- Delete car with ID 4
DELETE FROM cars
WHERE car_id = 4;

-- Verify deletion
SELECT * FROM cars;







