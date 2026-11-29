\set ON_ERROR_STOP on
\encoding UTF8

DROP SCHEMA IF EXISTS silver CASCADE;
CREATE SCHEMA silver;
CREATE VIEW silver.stg_categories AS
SELECT
    categoryid,
    TRIM(categoryname)              AS categoryname,
    NULLIF(TRIM(description), '')   AS description
FROM bronze.categories;
CREATE VIEW silver.stg_customers AS
SELECT
    customerid,
    REPLACE(TRIM(customername), '''''', '''')             AS customername,
    REPLACE(TRIM(contactname),  '''''', '''')             AS contactname,
    NULLIF(REPLACE(TRIM(address), '''''', ''''), '')      AS address,
    NULLIF(TRIM(city), '')                                AS city,
    NULLIF(TRIM(postalcode), '')                          AS postalcode,
    NULLIF(TRIM(country), '')                             AS country
FROM bronze.customers;
CREATE VIEW silver.stg_employees AS
SELECT
    employeeid,
    TRIM(firstname)                         AS firstname,
    TRIM(lastname)                          AS lastname,
    TRIM(firstname) || ' ' || TRIM(lastname) AS fullname,
    birthdate::DATE                         AS birthdate,
    NULLIF(TRIM(photo), '')                 AS photo,
    NULLIF(TRIM(notes), '')                 AS notes
FROM bronze.employees;

CREATE VIEW silver.stg_shippers AS
SELECT
    shipperid,
    TRIM(shippername)          AS shippername,
    NULLIF(TRIM(phone), '')    AS phone
FROM bronze.shippers;


CREATE VIEW silver.stg_suppliers AS
SELECT
    supplierid,
    TRIM(suppliername)              AS suppliername,
    NULLIF(TRIM(contactname), '')   AS contactname,
    NULLIF(TRIM(address), '')       AS address,
    NULLIF(TRIM(city), '')          AS city,
    NULLIF(TRIM(postalcode), '')    AS postalcode,
    NULLIF(TRIM(country), '')       AS country,
    NULLIF(TRIM(phone), '')         AS phone
FROM bronze.suppliers;


CREATE VIEW silver.stg_products AS
SELECT
    productid,
    TRIM(productname)        AS productname,
    supplierid,
    categoryid,
    NULLIF(TRIM(unit), '')   AS unit,
    price
FROM bronze.products;

CREATE VIEW silver.stg_orders AS
SELECT
    orderid,
    customerid,
    employeeid,
    shipperid,
    orderdate::DATE AS orderdate
FROM bronze.orders;


CREATE VIEW silver.stg_orderdetails AS
SELECT
    orderdetailid,
    orderid,
    productid,
    quantity
FROM bronze.orderdetails
WHERE quantity > 0;

SELECT customerid, customername, postalcode
FROM silver.stg_customers
WHERE customerid IN (9, 11, 37);
