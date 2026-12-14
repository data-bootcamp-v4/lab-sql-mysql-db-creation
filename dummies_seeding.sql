USE Car_Dealership_Company;

#Cars (using NULL if any optional field is absent)
INSERT INTO Cars (Car_ID, VIN, Manufacturer, Model, Year, Color)
VALUES
    (1, '3K096I98581DHSNUP', 'Volkswagen', 'Tiguan', 2019, 'Blue'),
    (2, 'ZM8G7BEUQZ97IH46V', 'Peugeot', 'Rifter', 2019, 'Red'),
    (3, 'RKXVNNIHLVVZOUB4M', 'Ford', 'Fusion', 2018, 'White'),
    (4, 'HKNDGS7CU31E9Z7JW', 'Toyota', 'RAV4', 2018, 'Silver'),
    (5, 'DAM41UDN3CHU2WVF6', 'Volvo', 'V60', 2019, 'Gray'),
    (6, 'DAM41UDN3CHU2WVF6', 'Volvo', 'V60 Cross Country', 2019, 'Gray');

#Customers
INSERT INTO Customers (Customer_ID, Name, Phone, Email, Address, City, State_Province, Country, Zip_Postal_Code)
VALUES
    (1, 'Pablo Picasso', '+34 636 17 63 82', NULL, 'Paseo de la Chopera, 14', 'Madrid', 'Madrid', 'Spain', '28045'),
    (2, 'Abraham Lincoln', '+1 305 907 7086', NULL, '120 SW 8th St', 'Miami', 'Florida', 'United States', '33130'),
    (3, 'Napoléon Bonaparte', '+33 1 79 75 40 00', NULL, '40 Rue du Colisée', 'Paris', 'Île-de-France', 'France', '75008');

#Salespersons
INSERT INTO Salespersons (Staff_ID, Name)
VALUES
    (1, 'Petey Cruiser'),
    (2, 'Anna Sthesia'),
    (3, 'Paul Molive'),
    (4, 'Gail Forcewind'),
    (5, 'Paige Turner'),
    (6, 'Bob Frapples'),
    (7, 'Walter Melon'),
    (8, 'Shonda Leer');


#Stores (one per city in your Salespersons dummy list):
INSERT INTO Stores (Store_ID, Name)
VALUES
    (1, 'Madrid'),
    (2, 'Barcelona'),
    (3, 'Berlin'),
    (4, 'Paris'),
    (5, 'Miami'),
    (6, 'Mexico City'),
    (7, 'Amsterdam'),
    (8, 'São Paulo');

INSERT INTO Staff_Stores (Staff_ID, Store_ID)
VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8);

#Invoices (dates in YYYY-MM-DD; Store_ID set to NULL if no store is attached yet)
INSERT INTO Invoices (Invoice_ID, Invoice_Number, Invoice_Date, Car_ID, Customer_ID, Store_ID, Staff_ID)
VALUES
    (1, '852399038', '2018-08-22', 1, 1, NULL, 3),
    (2, '731166526', '2018-12-31', 3, 3, NULL, 5),
    (3, '271135104', '2019-01-22', 2, 2, NULL, 7);