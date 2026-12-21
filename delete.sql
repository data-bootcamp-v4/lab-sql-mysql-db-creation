USE lab_mysql;

-- 1. First, check the rows that will be deleted
SELECT * FROM cars
WHERE vin = 'DAM41UDN3CHU2WVF6';

-- 2. Delete the duplicated car
-- (The task's "car ID #4" is based on numbering that starts at 0;
--  since AUTO_INCREMENT starts at 1, this car has id = 5 in our table)
DELETE FROM cars
WHERE id = 5;

-- 3. Check the result
SELECT * FROM cars;