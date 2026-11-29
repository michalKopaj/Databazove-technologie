\set ON_ERROR_STOP on
\encoding UTF8

DROP SCHEMA IF EXISTS bronze CASCADE;
CREATE SCHEMA bronze;

CREATE TABLE bronze.categories (
    categoryid    INTEGER PRIMARY KEY,
    categoryname  VARCHAR(50),
    description   TEXT
);
CREATE TABLE bronze.customers (
    customerid    INTEGER PRIMARY KEY,
    customername  VARCHAR(100),
    contactname   VARCHAR(100),
    address       VARCHAR(150),
    city          VARCHAR(50),
    postalcode    VARCHAR(20),
    country       VARCHAR(50)
);
CREATE TABLE bronze.employees (
    employeeid    INTEGER PRIMARY KEY,
    lastname      VARCHAR(50),
    firstname     VARCHAR(50),
    birthdate     TIMESTAMP,
    photo         VARCHAR(100),
    notes         TEXT
);
CREATE TABLE bronze.shippers (
    shipperid     INTEGER PRIMARY KEY,
    shippername   VARCHAR(100),
    phone         VARCHAR(30)
);

CREATE TABLE bronze.suppliers (
    supplierid    INTEGER PRIMARY KEY,
    suppliername  VARCHAR(100),
    contactname   VARCHAR(100),
    address       VARCHAR(150),
    city          VARCHAR(50),
    postalcode    VARCHAR(20),
    country       VARCHAR(50),
    phone         VARCHAR(30)
);

CREATE TABLE bronze.products (
    productid     INTEGER PRIMARY KEY,
    productname   VARCHAR(100),
    supplierid    INTEGER,
    categoryid    INTEGER,
    unit          VARCHAR(50),
    price         NUMERIC(10,2)
);

CREATE TABLE bronze.orders (
    orderid       INTEGER PRIMARY KEY,
    customerid    INTEGER,
    employeeid    INTEGER,
    orderdate     TIMESTAMP,
    shipperid     INTEGER
);

CREATE TABLE bronze.orderdetails (
    orderdetailid INTEGER PRIMARY KEY,
    orderid       INTEGER,
    productid     INTEGER,
    quantity      INTEGER
);

\copy bronze.categories   FROM 'categories.csv'   WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.customers    FROM 'customers.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.employees    FROM 'employees.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.shippers     FROM 'shippers.csv'     WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.suppliers    FROM 'suppliers.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.products     FROM 'products.csv'     WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.orders       FROM 'orders.csv'       WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.orderdetails FROM 'orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')

SELECT 'categories' AS tabulka, COUNT(*) AS pocet FROM bronze.categories
UNION ALL SELECT 'customers',    COUNT(*) FROM bronze.customers
UNION ALL SELECT 'employees',    COUNT(*) FROM bronze.employees
UNION ALL SELECT 'shippers',     COUNT(*) FROM bronze.shippers
UNION ALL SELECT 'suppliers',    COUNT(*) FROM bronze.suppliers
UNION ALL SELECT 'products',     COUNT(*) FROM bronze.products
UNION ALL SELECT 'orders',       COUNT(*) FROM bronze.orders
UNION ALL SELECT 'orderdetails', COUNT(*) FROM bronze.orderdetails;
