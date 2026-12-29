-- Aliases

-- Creation of Drivers table is avialable in tables

-- first check the table data
select * from company.drivers;

-- alias on columns
select id as DriverID, name as DriverName from company.drivers;

select id DriverID, name DriverName from company.drivers;

select id "Driver ID", name "Driver Name" from company.drivers;

select id 'Driver ID', name 'Driver Name' from company.drivers;

-- alias on table
select id, name from company.drivers as d;

select * from company.drivers as d;

select * from company.drivers d;
