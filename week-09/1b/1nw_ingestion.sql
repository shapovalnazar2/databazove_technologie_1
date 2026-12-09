CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.categories (
    categoryid      INTEGER PRIMARY KEY,
    categoryname    VARCHAR(50) NOT NULL,
    description     TEXT
);

CREATE TABLE IF NOT EXISTS bronze.suppliers (
    supplierid      INTEGER PRIMARY KEY,
    suppliername    VARCHAR(100) NOT NULL,
    contactname     VARCHAR(100),
    address         VARCHAR(100),
    city            VARCHAR(50),
    postalcode      VARCHAR(20),
    country         VARCHAR(50),
    phone           VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS bronze.shippers (
    shipperid       INTEGER PRIMARY KEY,
    shippername     VARCHAR(50) NOT NULL,
    phone           VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS bronze.products (
    productid       INTEGER PRIMARY KEY,
    productname     VARCHAR(100) NOT NULL,
    supplierid      INTEGER NOT NULL,
    categoryid      INTEGER NOT NULL,
    unit            VARCHAR(100),
    price           NUMERIC(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS bronze.employees (
    employeeid      INTEGER PRIMARY KEY,
    lastname        VARCHAR(50) NOT NULL,
    firstname       VARCHAR(50) NOT NULL,
    birthdate       TIMESTAMP,
    photo           VARCHAR(100),
    notes           TEXT
);

CREATE TABLE IF NOT EXISTS bronze.customers (
    customerid      INTEGER PRIMARY KEY,
    customername    VARCHAR(100) NOT NULL,
    contactname     VARCHAR(100),
    address         VARCHAR(100),
    city            VARCHAR(50),
    postalcode      VARCHAR(20),
    country         VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS bronze.orders (
    orderid         INTEGER PRIMARY KEY,
    customerid      INTEGER NOT NULL,
    employeeid      INTEGER NOT NULL,
    orderdate       TIMESTAMP NOT NULL,
    shipperid       INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS bronze.orderdetails (
    orderdetailid  INTEGER PRIMARY KEY,
    orderid         INTEGER NOT NULL,
    productid       INTEGER NOT NULL,
    quantity        INTEGER NOT NULL
);

TRUNCATE TABLE
    bronze.orderdetails, bronze.orders, bronze.customers, bronze.employees,
    bronze.products, bronze.shippers, bronze.suppliers, bronze.categories;

\copy bronze.categories(categoryid, categoryname, description) FROM 'categories.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.suppliers(supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM 'suppliers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.shippers(shipperid, shippername, phone) FROM 'shippers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.products(productid, productname, supplierid, categoryid, unit, price) FROM 'products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.employees(employeeid, lastname, firstname, birthdate, photo, notes) FROM 'employees.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.customers(customerid, customername, contactname, address, city, postalcode, country) FROM 'customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.orders(orderid, customerid, employeeid, orderdate, shipperid) FROM 'orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.orderdetails(orderdetailid, orderid, productid, quantity) FROM 'orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

SELECT 'categories' AS table_name, COUNT(*) FROM bronze.categories
UNION ALL SELECT 'suppliers', COUNT(*) FROM bronze.suppliers
UNION ALL SELECT 'shippers', COUNT(*) FROM bronze.shippers
UNION ALL SELECT 'products', COUNT(*) FROM bronze.products
UNION ALL SELECT 'employees', COUNT(*) FROM bronze.employees
UNION ALL SELECT 'customers', COUNT(*) FROM bronze.customers
UNION ALL SELECT 'orders', COUNT(*) FROM bronze.orders
UNION ALL SELECT 'orderdetails', COUNT(*) FROM bronze.orderdetails;