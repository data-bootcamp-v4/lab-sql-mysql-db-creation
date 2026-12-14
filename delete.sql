USE lab_mysql;

-- Remove the duplicated car entry (same VIN DAM41UDN3CHU2WVF6).
-- Cars 5 and 6 share this VIN; we keep car 5 and delete car 6.
-- Deleting by primary key (id) does not trigger safe update mode.
DELETE FROM Cars
WHERE id = 6;

-- Check the result
SELECT * FROM Cars;