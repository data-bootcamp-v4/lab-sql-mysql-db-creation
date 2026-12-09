-- Select the database
USE lab_mysql;

-- Delete the duplicated car record
-- The README specifies ID 4, but the duplicated VIN belongs to IDs 5 and 6.
-- Retain ID 5 and remove ID 6 to resolve the duplicated VIN.
DELETE FROM cars
WHERE id = 6
AND vin = 'DAM41UDN3CHU2WVF6';