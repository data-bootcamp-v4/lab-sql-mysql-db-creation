# Database creation and selection
CREATE database IF NOT EXISTS Car_Dealership_Company;

USE Car_Dealership_Company; #selecciona a base de dados

#DROP Tables
DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Staff_Stores;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Salespersons;
DROP TABLE IF EXISTS Stores;

# Table creation
#DROP TABLE IF EXISTS  Cars;
CREATE TABLE Cars (
	Car_ID INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) UNIQUE NOT NULL,
    Manufacturer VARCHAR(255) NOT NULL,
    Model VARCHAR(255) NOT NULL,
    Year INT,
    Color VARCHAR(255)
);

#DROP TABLE IF EXISTS Customers; 
CREATE TABLE Customers (
	Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Phone VARCHAR(50),
    Email VARCHAR(255),
    Address VARCHAR(255),
    City VARCHAR(100),
    State_Province VARCHAR(100),
    Country VARCHAR(100),
    Zip_Postal_Code VARCHAR(30)
);

DROP TABLE IF EXISTS Salespersons;
CREATE TABLE Salespersons (
	Staff_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL
);

#DROP TABLE IF EXISTS Stores;
CREATE TABLE Stores (
	Store_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL
);

#DROP TABLE IF EXISTS Staff_Stores;	#as Juntion table
CREATE TABLE Staff_Stores (
	Staff_ID INT NOT NULL,
    Store_ID INT  NOT NULL,
    PRIMARY KEY (Staff_ID, Store_ID)
);

DROP TABLE IF EXISTS Invoices;
CREATE TABLE Invoices(
	Invoice_ID INT AUTO_INCREMENT PRIMARY KEY,
    Invoice_Number VARCHAR(100) UNIQUE NOT NULL,
    Invoice_Date DATE NOT NULL,
    Car_ID INT NOT NULL,
    Customer_ID INT NOT NULL,
    Store_ID INT NOT NULL,
    Staff_ID INT NOT NULL
);


# Data insertion
#INSERT INTO Cars;

# Relationships (foreign keys)
ALTER TABLE Staff_Stores
    ADD CONSTRAINT fk_staff_stores_staff
    FOREIGN KEY (Staff_ID) REFERENCES Salespersons(Staff_ID);

ALTER TABLE Staff_Stores
    ADD CONSTRAINT fk_staff_stores_store
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID);

ALTER TABLE Invoices
    ADD CONSTRAINT fk_invoices_car
    FOREIGN KEY (Car_ID) REFERENCES Cars(Car_ID);

ALTER TABLE Invoices
    ADD CONSTRAINT fk_invoices_customer
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID);

ALTER TABLE Invoices
    ADD CONSTRAINT fk_invoices_store
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID);

ALTER TABLE Invoices
    ADD CONSTRAINT fk_invoices_staff
    FOREIGN KEY (Staff_ID) REFERENCES Salespersons(Staff_ID);

# Queries (SELECT)
SELECT * FROM Invoices;