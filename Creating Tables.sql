--Creating Tables Firstly--
--Products Table--
CREATE TABLE products (
product_id VARCHAR(10) PRIMARY KEY,
product_name TEXT,
category TEXT,
cost_price NUMERIC (10,2),
selling_price NUMERIC (10,2)
);

--Sales Table--
CREATE TABLE sales (
sale_id VARCHAR(10) PRIMARY KEY,
product_id VARCHAR(10),
date DATE,
quantity INT,
revenue NUMERIC(10,2),
store_id TEXT,
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

--Calendar Table--
CREATE TABLE calendar (
date DATE PRIMARY KEY,
year INT,
month INT,
week INT,
weekday TEXT
);

--Inventory Table--
CREATE TABLE inventory (
product_id VARCHAR(10),
date DATE,
opening_stock INT,
purchased INT,
sold INT,
closing_stock INT,
PRIMARY KEY (product_id, date),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

--After Creating All of these tables, I import csv files in them--
