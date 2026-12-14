-- Seed  for Car_Dealership_Company
-- Running AFTER schema script has created all tables and foreign keys.

USE Car_Dealership_Company;

#Parent tables first (referenced by Staff_Stores and Invoices)
INSERT INTO Cars (Car_ID, VIN, Manufacturer, Model, Year, Color)
VALUES
    (1, '1HGCM82633A004352', 'Honda', 'Accord', 2026, 'Silver'),
    (2, '2T1BURHE0JC123456', 'Toyota', 'Corolla', 2026, 'White'),
    (3, 'WBA53AK05RC123789', 'BMW', '330i', 2026, 'Black'),
    (4, 'WAUENAF45RA654321', 'Audi', 'A4', 2026, 'Blue');

INSERT INTO Customers (Customer_ID, Name, Phone, Email, Address, City, State_Province, Country, Zip_Postal_Code)
VALUES
    (1, 'Ana Silva', '+351 291 100 101', 'ana.silva@example.com', 'Rua das Flores 12', 'Funchal', 'Madeira', 'Portugal', '9000-095'),
    (2, 'Bruno Mendes', '+351 291 200 202', 'bruno.mendes@example.com', 'Estrada Principal 45', 'Câmara de Lobos', 'Madeira', 'Portugal', '9300-110'),
    (3, 'Carla Freitas', '+351 291 300 303', 'carla.freitas@example.com', 'Av. Arriaga 88', 'Funchal', 'Madeira', 'Portugal', '9000-060');

INSERT INTO Salespersons (Staff_ID, Name)
VALUES
    (1, 'Tiago Costa'),
    (2, 'Inês Abreu'),
    (3, 'Diogo Vasconcelos');

INSERT INTO Stores (Store_ID, Name)
VALUES
    (1, 'Calheta Branch'),
    (2, 'Funchal Central');

#Junction table (links Salespersons and Stores)
INSERT INTO Staff_Stores (Staff_ID, Store_ID)
VALUES
    (1, 1),
    (1, 2),
    (2, 2),
    (3, 1);

#Child table (Car_ID is UNIQUE so each new car is sold once)
INSERT INTO Invoices (Invoice_ID, Invoice_Number, Invoice_Date, Car_ID, Customer_ID, Store_ID, Staff_ID)
VALUES
    (1, 'INV-2026-0001', '2026-12-02', 1, 1, 1, 1),
    (2, 'INV-2026-0002', '2026-12-05', 2, 1, 2, 2),
    (3, 'INV-2026-0003', '2026-12-10', 3, 2, 2, 2),
    (4, 'INV-2026-0004', '2026-12-14', 4, 3, 1, 3);