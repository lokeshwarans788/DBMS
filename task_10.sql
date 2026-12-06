CREATE DATABASE AdvancedSQLDB1;
USE AdvancedSQLDB1;

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer VARCHAR(30),
    product VARCHAR(30),
    category VARCHAR(30),
    price INT,
    quantity INT
);

INSERT INTO Sales VALUES
(1,'Arun','Laptop','Electronics',50000,2),
(2,'Priya','Mobile','Electronics',20000,3),
(3,'Kumar','Keyboard','Accessories',1000,5),
(4,'Arun','Mouse','Accessories',500,4),
(5,'Hema','Chair','Furniture',3000,2),
(6,'Priya','Laptop','Electronics',50000,1),
(7,'Moni','Mobile','Electronics',20000,2);

SELECT * FROM Sales;

SELECT product, price
FROM Sales
WHERE price > (SELECT AVG(price) FROM Sales);

SELECT customer,
SUM(price * quantity) AS Total_Purchase
FROM Sales
GROUP BY customer
HAVING SUM(price * quantity) =
(
    SELECT MAX(total)
    FROM (
        SELECT SUM(price * quantity) AS total
        FROM Sales
        GROUP BY customer
    ) AS T
);

SELECT product, price
FROM Sales
WHERE price > 10000;

SELECT product, price
FROM Sales
WHERE price = (SELECT MAX(price) FROM Sales);

SELECT category,
SUM(price * quantity) AS Total_Sales
FROM Sales
GROUP BY category;

SELECT customer, product, category,
price, quantity,
(price * quantity) AS Total_Amount
FROM Sales
WHERE price > (SELECT AVG(price) FROM Sales)
ORDER BY Total_Amount DESC;
