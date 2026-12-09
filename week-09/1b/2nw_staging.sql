CREATE SCHEMA IF NOT EXISTS silver;

CREATE OR REPLACE VIEW silver.categories AS
SELECT categoryid, categoryname, description
FROM bronze.categories;

CREATE OR REPLACE VIEW silver.suppliers AS
SELECT supplierid, suppliername, contactname, address, city, postalcode, country, phone
FROM bronze.suppliers;

CREATE OR REPLACE VIEW silver.shippers AS
SELECT shipperid, shippername, phone
FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.products AS
SELECT productid, productname, supplierid, categoryid, unit, price
FROM bronze.products;

CREATE OR REPLACE VIEW silver.employees AS
SELECT employeeid, lastname, firstname, birthdate, photo, notes
FROM bronze.employees;

CREATE OR REPLACE VIEW silver.customers AS
SELECT customerid, customername, contactname, address, city, postalcode, country
FROM bronze.customers;

CREATE OR REPLACE VIEW silver.orders AS
SELECT orderid, customerid, employeeid, orderdate, shipperid
FROM bronze.orders;

CREATE OR REPLACE VIEW silver.orderdetails AS
SELECT orderdetailid, orderid, productid, quantity
FROM bronze.orderdetails;