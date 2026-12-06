CREATE DATABASE SalesDB1;
USE SalesDB1;

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer VARCHAR(30),
    product VARCHAR(30),
    category VARCHAR(30),
    quantity INT,
    price INT
);

INSERT INTO Sales VALUES
(1,'Arun','Laptop','Electronics',2,50000),
(2,'Priya','Mobile','Electronics',3,20000),
(3,'Kumar','Keyboard','Accessories',5,1000),
(4,'Arun','Mouse','Accessories',4,500),
(5,'Hema','Chair','Furniture',2,3000),
(6,'Priya','Laptop','Electronics',1,50000),
(7,'Moni','Mobile','Electronics',2,20000),
(8,'Kumar','Mouse','Accessories',6,500),
(9,'Arun','Keyboard','Accessories',3,1000),
(10,'Hema','Mobile','Electronics',1,20000);

SELECT customer, product, category,
quantity, price,
quantity * price AS Total
FROM Sales;

SELECT
COUNT(*) AS Total_Orders,
SUM(quantity) AS Total_Quantity,
AVG(price) AS Average_Price,
MIN(price) AS Minimum_Price,
MAX(price) AS Maximum_Price,
SUM(quantity * price) AS Total_Sales
FROM Sales;

SELECT customer,
SUM(quantity * price) AS Purchase_Amount
FROM Sales
GROUP BY customer
ORDER BY Purchase_Amount DESC;

SELECT product,
SUM(quantity) AS Total_Sold
FROM Sales
GROUP BY product
ORDER BY Total_Sold DESC;

SELECT category,
SUM(quantity * price) AS Category_Sales
FROM Sales
GROUP BY category;
