CREATE DATABASE IF NOT EXISTS module9_sql;
USE module9_sql;

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    City VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);


INSERT INTO Customers (Customer_ID, Customer_Name, City) VALUES
(1, 'Aarav Sharma', 'Dhaka'),
(2, 'Nusrat Jahan', 'Chattogram'),
(3, 'Liam Carter', 'Austin'),
(4, 'Sofia Alvarez', 'Denver'),
(5, 'Tariq Mahmud', 'Sylhet'),
(6, 'Maya Lin', 'Seattle'),
(7, 'Rohan Das', 'Khulna'),
(8, 'Hannah Abbott', 'Chicago'),
(9, 'Zayan Chowdhury', 'Rajshahi'),
(10, 'Chloe Bennett', 'Boston');


INSERT INTO Orders (Order_ID, Customer_ID, Product, Quantity, Price) VALUES
(101, 1, 'Laptop Pro 16', 2, 75000.00),
(102, 1, 'Wireless Mouse', 3, 1800.00),
(103, 2, 'Smartphone X', 2, 55000.00),
(104, 2, 'USB-C Hub', 4, 3200.00),
(105, 3, '4K Monitor', 2, 34000.00),
(106, 3, 'Mechanical Keyboard', 5, 6500.00),
(107, 4, 'Laptop Pro 16', 1, 75000.00),
(108, 4, 'Noise-Canceling Headphones', 3, 12000.00),
(109, 5, 'Tablet Air', 2, 42000.00),
(110, 5, 'Wireless Mouse', 2, 1800.00),
(111, 6, 'Smartphone X', 1, 55000.00),
(112, 6, '4K Monitor', 1, 34000.00),
(113, 7, 'Mechanical Keyboard', 3, 6500.00),
(114, 7, 'USB-C Hub', 2, 3200.00),
(115, 8, 'Noise-Canceling Headphones', 2, 12000.00),
(116, 8, 'Tablet Air', 1, 42000.00),
(117, 1, '4K Monitor', 1, 34000.00),
(118, 3, 'Wireless Mouse', 4, 1800.00),
(119, 4, 'USB-C Hub', 3, 3200.00),
(120, 6, 'Mechanical Keyboard', 2, 6500.00);








SELECT
    c.Customer_Name,
    c.City,
    o.Product,
    o.Quantity,
    o.Price
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID;


SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    o.Order_ID,
    o.Product,
    o.Quantity,
    o.Price
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_ID = o.Customer_ID;


SELECT
    Product,
    SUM(Quantity * Price) AS Total_Sales
FROM Orders
GROUP BY Product
ORDER BY Total_Sales DESC;


SELECT
    Product,
    SUM(Quantity) AS Total_Quantity
FROM Orders
GROUP BY Product
ORDER BY Total_Quantity DESC;


SELECT
    Product,
    SUM(Quantity * Price) AS Total_Sales
FROM Orders
GROUP BY Product
HAVING SUM(Quantity * Price) > 100000
ORDER BY Total_Sales DESC;


SELECT
    c.Customer_Name,
    COALESCE(SUM(o.Quantity * o.Price), 0) AS Total_Sales
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Sales DESC;


SELECT
    c.Customer_Name,
    SUM(o.Quantity * o.Price) AS Total_Sales
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
HAVING SUM(o.Quantity * o.Price) > (
    SELECT AVG(Customer_Total)
    FROM (
        SELECT SUM(Quantity * Price) AS Customer_Total
        FROM Orders
        GROUP BY Customer_ID
    ) AS Customer_Totals
)
ORDER BY Total_Sales DESC;


SELECT
    c.Customer_Name,
    o.Product,
    SUM(o.Quantity * o.Price) AS Total_Sales
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name, o.Product
ORDER BY Total_Sales DESC;


