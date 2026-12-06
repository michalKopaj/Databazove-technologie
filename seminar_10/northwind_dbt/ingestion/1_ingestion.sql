\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.categories(
    category_id TEXT, category_name TEXT, description TEXT,
    _source_file TEXT DEFAULT 'categories.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.customers(
    customer_id TEXT, customer_name TEXT, contact_name TEXT, address TEXT,
    city TEXT, postal_code TEXT, country TEXT,
    _source_file TEXT DEFAULT 'customers.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.employees(
    employee_id TEXT, last_name TEXT, first_name TEXT, birth_date TEXT, photo TEXT, notes TEXT,
    _source_file TEXT DEFAULT 'employees.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.shippers(
    shipper_id TEXT, shipper_name TEXT, phone TEXT,
    _source_file TEXT DEFAULT 'shippers.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.suppliers(
    supplier_id TEXT, supplier_name TEXT, contact_name TEXT, address TEXT,
    city TEXT, postal_code TEXT, country TEXT, phone TEXT,
    _source_file TEXT DEFAULT 'suppliers.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.products(
    product_id TEXT, product_name TEXT, supplier_id TEXT, category_id TEXT, unit TEXT, price TEXT,
    _source_file TEXT DEFAULT 'products.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.orders(
    order_id TEXT, customer_id TEXT, employee_id TEXT, order_date TEXT, shipper_id TEXT,
    _source_file TEXT DEFAULT 'orders.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.order_details(
    order_detail_id TEXT, order_id TEXT, product_id TEXT, quantity TEXT,
    _source_file TEXT DEFAULT 'orderdetails.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

BEGIN;
TRUNCATE bronze.categories, bronze.customers, bronze.employees, bronze.shippers,
         bronze.suppliers, bronze.products, bronze.orders, bronze.order_details;

\COPY bronze.categories(category_id,category_name,description) FROM 'data/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.customers(customer_id,customer_name,contact_name,address,city,postal_code,country) FROM 'data/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.employees(employee_id,last_name,first_name,birth_date,photo,notes) FROM 'data/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.shippers(shipper_id,shipper_name,phone) FROM 'data/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.suppliers(supplier_id,supplier_name,contact_name,address,city,postal_code,country,phone) FROM 'data/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.products(product_id,product_name,supplier_id,category_id,unit,price) FROM 'data/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.orders(order_id,customer_id,employee_id,order_date,shipper_id) FROM 'data/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')
\COPY bronze.order_details(order_detail_id,order_id,product_id,quantity) FROM 'data/orderdetails.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')

COMMIT;