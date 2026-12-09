-- Create the database
CREATE DATABASE IF NOT EXISTS lab_mysql;

-- Select the database
USE lab_mysql;

-- Drop existing tables in dependency order
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS salespersons;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS cars;

-- Create the cars table
CREATE TABLE cars (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vin VARCHAR(17) NOT NULL,
    manufacturer VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year YEAR NOT NULL,
    color VARCHAR(30) NOT NULL
);

-- Create the customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cust_id INT NOT NULL UNIQUE,
    cust_name VARCHAR(100) NOT NULL,
    cust_phone VARCHAR(30) NOT NULL,
    cust_email VARCHAR(100),
    cust_address VARCHAR(150) NOT NULL,
    cust_city VARCHAR(50) NOT NULL,
    cust_state VARCHAR(50),
    cust_country VARCHAR(50) NOT NULL,
    cust_zipcode VARCHAR(20) NOT NULL
);

-- Create the salespersons table
CREATE TABLE salespersons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id VARCHAR(5) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    store VARCHAR(50) NOT NULL
);

-- Create the invoices table
CREATE TABLE invoices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_number INT NOT NULL UNIQUE,
    date DATE NOT NULL,
    car INT NOT NULL UNIQUE,
    customer INT NOT NULL,
    salesperson INT NOT NULL,
    CONSTRAINT fk_invoices_cars
        FOREIGN KEY (car) REFERENCES cars(id),
    CONSTRAINT fk_invoices_customers
        FOREIGN KEY (customer) REFERENCES customers(id),
    CONSTRAINT fk_invoices_salespersons
        FOREIGN KEY (salesperson) REFERENCES salespersons(id)
);