CREATE DATABASE IF NOT EXISTS lab_mysql;

USE lab_mysql;
-- In order to erase the tables each time we excecute the code while doing testing. 
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS salespersons;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS cars;

CREATE TABLE cars (
    id INT AUTO_INCREMENT PRIMARY KEY, -- auto increment to enumerate each row from 1
    vin CHAR(17) NOT NULL UNIQUE,   -- no more than 17 characters and cannot be null
    manufacturer VARCHAR(50) NOT NULL, -- no more than 50 characters and cannot be null
    model VARCHAR(50) NOT NULL, 
    year YEAR NOT NULL,
    color VARCHAR(30) -- no more than 30 characters
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customers_id INT NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    zip_code VARCHAR(15)
);

CREATE TABLE salespersons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id VARCHAR(5) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    store VARCHAR(100) NOT NULL
);

CREATE TABLE invoices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_number INT NOT NULL,
    date DATE NOT NULL,
    cars_id INT NOT NULL,
    customers_id INT NOT NULL,
    salesperson_id INT NOT NULL,

    FOREIGN KEY (cars_id)
        REFERENCES cars(id),

    FOREIGN KEY (customers_id)
        REFERENCES customers(id),

    FOREIGN KEY (salesperson_id)
        REFERENCES salespersons(id)
);

