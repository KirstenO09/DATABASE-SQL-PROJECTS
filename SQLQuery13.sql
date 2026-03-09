CREATE DATABASE bakeryDB;



USE [bakeryDB]
GO

CREATE TABLE tbl_items (
item_ID INT PRIMARY KEY NOT NULL IDENTITY (100,1),
item_name VARCHAR(255) NOT NULL, 
category VARCHAR(255) NOT NULL,
price MONEY NOT NULL,
stock_quantity INT NOT NULL
);

CREATE TABLE tbl_orders (
order_ID INT PRIMARY KEY NOT NULL IDENTITY (1,1),
order_date DATE NOT NULL,
item_ID INT NOT NULL,
quantity INT NOT NULL,
total_cost MONEY NOT NULL,
payment_method VARCHAR(255) NOT NULL
FOREIGN KEY (item_ID) REFERENCES tbl_items(item_ID)

);


INSERT INTO tbl_items
(item_name, category, price, stock_quantity)
VALUES
('banana bread', 'bread', 6.99, 100),
('crossiant', 'pastry', 5.99, 80),
('chocolate cake', 'cake',8.99, 40),
('cherry pie', 'pie', 7.99, 50),
('sugar cookie', 'cookie', 4.99, 200),
('danish', 'pastry', 4.99, 150),
('eclair', 'pastry', 4.99, 180)
;

SELECT * FROM tbl_items;

INSERT INTO tbl_orders
(order_date, item_ID, quantity, total_cost, payment_method)
VALUES
('2025-09-16', 100, 4, 27.96, 'cash'),
('2025-09-10', 101, 5, 29.95, 'debit card'),
('2025-09-13', 102, 1, 8.99, 'credit card'),
('2025-09-11', 103, 2, 15.98, 'debit card'),
('2025-09-15', 104, 6, 29.94, 'cash'),
('2025-09-14', 105, 3, 29.94, 'credit card'),
('2025-09-12', 106, 4, 29.94, 'cash')
;

SELECT * FROM tbl_orders;