\set ON_ERROR_STOP on
\encoding UTF8

DROP SCHEMA IF EXISTS gold CASCADE;
CREATE SCHEMA gold;

CREATE TABLE gold.dim_date (
    date_id       INTEGER PRIMARY KEY,     
    full_date     DATE NOT NULL,
    day           SMALLINT,
    day_of_week   SMALLINT,                 
    day_name      VARCHAR(10),
    week          SMALLINT,
    month         SMALLINT,
    month_name    VARCHAR(10),
    quarter       SMALLINT,
    year          SMALLINT,
    is_weekend    BOOLEAN
);

CREATE TABLE gold.dim_customer (
    customer_id   INTEGER PRIMARY KEY,
    customername  VARCHAR(100),
    contactname   VARCHAR(100),
    address       VARCHAR(150),
    city          VARCHAR(50),
    postalcode    VARCHAR(20),
    country       VARCHAR(50)
);

CREATE TABLE gold.dim_employee (
    employee_id   INTEGER PRIMARY KEY,
    firstname     VARCHAR(50),
    lastname      VARCHAR(50),
    fullname      VARCHAR(101),
    birthdate     DATE
);

CREATE TABLE gold.dim_shipper (
    shipper_id    INTEGER PRIMARY KEY,
    shippername   VARCHAR(100),
    phone         VARCHAR(30)
);

CREATE TABLE gold.dim_product (
    product_id        INTEGER PRIMARY KEY,
    productname       VARCHAR(100),
    unit              VARCHAR(50),
    price             NUMERIC(10,2),
    category_id       INTEGER,
    categoryname      VARCHAR(50),
    supplier_id       INTEGER,
    suppliername      VARCHAR(100),
    supplier_city     VARCHAR(50),
    supplier_country  VARCHAR(50)
);

CREATE TABLE gold.fact_orderdetails (
    orderdetail_id  INTEGER PRIMARY KEY,
    order_id        INTEGER NOT NULL,
    date_id         INTEGER NOT NULL REFERENCES gold.dim_date(date_id),
    customer_id     INTEGER NOT NULL REFERENCES gold.dim_customer(customer_id),
    employee_id     INTEGER NOT NULL REFERENCES gold.dim_employee(employee_id),
    shipper_id      INTEGER NOT NULL REFERENCES gold.dim_shipper(shipper_id),
    product_id      INTEGER NOT NULL REFERENCES gold.dim_product(product_id),
    quantity        INTEGER NOT NULL,
    price           NUMERIC(10,2) NOT NULL,
    total           NUMERIC(12,2) NOT NULL
);

INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INTEGER     AS date_id,
    d::DATE                             AS full_date,
    EXTRACT(DAY     FROM d)::SMALLINT   AS day,
    EXTRACT(ISODOW  FROM d)::SMALLINT   AS day_of_week,
    TRIM(TO_CHAR(d, 'Day'))             AS day_name,
    EXTRACT(WEEK    FROM d)::SMALLINT   AS week,
    EXTRACT(MONTH   FROM d)::SMALLINT   AS month,
    TRIM(TO_CHAR(d, 'Month'))           AS month_name,
    EXTRACT(QUARTER FROM d)::SMALLINT   AS quarter,
    EXTRACT(YEAR    FROM d)::SMALLINT   AS year,
    EXTRACT(ISODOW  FROM d) IN (6, 7)   AS is_weekend
FROM GENERATE_SERIES(
        (SELECT MIN(orderdate) FROM silver.stg_orders),
        (SELECT MAX(orderdate) FROM silver.stg_orders),
        INTERVAL '1 day'
     ) AS d;

INSERT INTO gold.dim_customer
SELECT customerid, customername, contactname, address, city, postalcode, country
FROM silver.stg_customers;

INSERT INTO gold.dim_employee
SELECT employeeid, firstname, lastname, fullname, birthdate
FROM silver.stg_employees;

INSERT INTO gold.dim_shipper
SELECT shipperid, shippername, phone
FROM silver.stg_shippers;

INSERT INTO gold.dim_product
SELECT
    p.productid, p.productname, p.unit, p.price,
    c.categoryid, c.categoryname,
    s.supplierid, s.suppliername, s.city, s.country
FROM silver.stg_products p
LEFT JOIN silver.stg_categories c ON c.categoryid = p.categoryid
LEFT JOIN silver.stg_suppliers  s ON s.supplierid = p.supplierid;


INSERT INTO gold.fact_orderdetails
SELECT
    od.orderdetailid,
    o.orderid,
    TO_CHAR(o.orderdate, 'YYYYMMDD')::INTEGER AS date_id,
    o.customerid,
    o.employeeid,
    o.shipperid,
    od.productid,
    od.quantity,
    p.price,
    od.quantity * p.price                     AS total
FROM silver.stg_orderdetails od
JOIN silver.stg_orders   o ON o.orderid   = od.orderid
JOIN silver.stg_products p ON p.productid = od.productid;

CREATE INDEX idx_fact_date     ON gold.fact_orderdetails (date_id);
CREATE INDEX idx_fact_customer ON gold.fact_orderdetails (customer_id);
CREATE INDEX idx_fact_employee ON gold.fact_orderdetails (employee_id);
CREATE INDEX idx_fact_shipper  ON gold.fact_orderdetails (shipper_id);
CREATE INDEX idx_fact_product  ON gold.fact_orderdetails (product_id);
CREATE INDEX idx_fact_order    ON gold.fact_orderdetails (order_id);
CREATE INDEX idx_dim_date_full ON gold.dim_date (full_date);
CREATE INDEX idx_dim_product_category ON gold.dim_product (category_id);

ANALYZE gold.dim_date;
ANALYZE gold.dim_customer;
ANALYZE gold.dim_employee;
ANALYZE gold.dim_shipper;
ANALYZE gold.dim_product;
ANALYZE gold.fact_orderdetails;

SELECT 'dim_date' AS tabulka, COUNT(*) AS pocet FROM gold.dim_date
UNION ALL SELECT 'dim_customer',      COUNT(*) FROM gold.dim_customer
UNION ALL SELECT 'dim_employee',      COUNT(*) FROM gold.dim_employee
UNION ALL SELECT 'dim_shipper',       COUNT(*) FROM gold.dim_shipper
UNION ALL SELECT 'dim_product',       COUNT(*) FROM gold.dim_product
UNION ALL SELECT 'fact_orderdetails', COUNT(*) FROM gold.fact_orderdetails;

SELECT d.year, d.quarter, p.categoryname, SUM(f.total) AS trzby
FROM gold.fact_orderdetails f
JOIN gold.dim_date    d ON d.date_id    = f.date_id
JOIN gold.dim_product p ON p.product_id = f.product_id
GROUP BY d.year, d.quarter, p.categoryname
ORDER BY d.year, d.quarter, trzby DESC
LIMIT 10;
