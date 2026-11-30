
USE Data_Digger;

-- 1. Create Customers Table
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(150)
);

-- 2. Insert 10 Customers
INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Mumbai'),
(2, 'Rahul Sharma', 'rahul@gmail.com', 'Ahmedabad'),
(3, 'Priya Patel', 'priya@gmail.com', 'Surat'),
(4, 'Amit Shah', 'amit@gmail.com', 'Vadodara'),
(5, 'Neha Mehta', 'neha@gmail.com', 'Rajkot'),
(6, 'Karan Desai', 'karan@gmail.com', 'Pune'),
(7, 'Riya Joshi', 'riya@gmail.com', 'Delhi'),
(8, 'Sneha Verma', 'sneha@gmail.com', 'Mumbai'),
(9, 'Vikas Patel', 'vikas@gmail.com', 'Ahmedabad'),
(10, 'Pooja Mehta', 'pooja@gmail.com', 'Surat');

-- 3. Retrieve All Customers
SELECT * FROM Customers;

-- 4. Update Customer Address
UPDATE Customers
SET Address = 'Bandra, Mumbai'
WHERE CustomerID = 1;

SELECT * FROM Customers;

-- 5. Delete Customer Using CustomerID
DELETE FROM Customers
WHERE CustomerID = 10;

SELECT * FROM Customers;

-- 6. Display Customers Named Alice
SELECT * FROM Customers
WHERE Name = 'Alice';


USE Data_Digger;

-- 1. Create Orders Table
DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 2. Insert 10 Sample Orders
INSERT INTO Orders VALUES
(101, 1, '2026-11-02', 2500.00),
(102, 2, '2026-11-05', 4500.00),
(103, 3, '2026-11-08', 3200.00),
(104, 4, '2026-11-10', 1800.00),
(105, 5, '2026-11-12', 5200.00),
(106, 6, '2026-11-15', 2750.00),
(107, 7, '2026-11-18', 6100.00),
(108, 8, '2026-11-21', 3900.00),
(109, 9, '2026-11-25', 7200.00),
(110, 1, '2026-11-28', 1500.00);

-- 3. Retrieve All Orders
SELECT * FROM Orders;

-- 4. Retrieve Orders Made by a Specific Customer
SELECT * FROM Orders
WHERE CustomerID = 1;

-- 5. Update an Order's Total Amount
UPDATE Orders
SET TotalAmount = 3000.00
WHERE OrderID = 101;

SELECT * FROM Orders;

-- 6. Delete an Order Using OrderID
DELETE FROM Orders
WHERE OrderID = 110;

SELECT * FROM Orders;

-- 7. Retrieve Orders Placed in the Last 30 Days
SELECT * FROM Orders
WHERE OrderDate >= CURRENT_DATE - INTERVAL 30 DAY;

-- 8. Retrieve Highest Order Amount
SELECT MAX(TotalAmount) AS Highest_Order
FROM Orders;

-- 9. Retrieve Lowest Order Amount
SELECT MIN(TotalAmount) AS Lowest_Order
FROM Orders;

-- 10. Retrieve Average Order Amount
SELECT AVG(TotalAmount) AS Average_Order
FROM Orders;

-- 11. Retrieve Highest, Lowest and Average Amount Together
SELECT
MAX(TotalAmount) AS Highest_Order,
MIN(TotalAmount) AS Lowest_Order,
AVG(TotalAmount) AS Average_Order
FROM Orders;


USE Data_Digger;

-- 1. Create Products Table
DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

-- 2. Insert 10 Sample Products
INSERT INTO Products VALUES
(201, 'Laptop', 55000.00, 10),
(202, 'Smartphone', 25000.00, 15),
(203, 'Headphones', 1500.00, 25),
(204, 'Keyboard', 800.00, 30),
(205, 'Mouse', 500.00, 40),
(206, 'Monitor', 12000.00, 8),
(207, 'Printer', 8500.00, 12),
(208, 'Tablet', 18000.00, 10),
(209, 'Smartwatch', 4500.00, 20),
(210, 'Speaker', 2200.00, 18);

-- 3. Retrieve All Products Sorted by Price in Descending Order
SELECT * FROM Products
ORDER BY Price DESC;

-- 4. Update the Price of a Specific Product
UPDATE Products
SET Price = 58000.00
WHERE ProductID = 201;

SELECT * FROM Products;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM Products
WHERE Stock = 0;

SELECT * FROM Products;

-- 6. Retrieve Products Whose Price Is Between 500 and 2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- 7. Retrieve the Most Expensive Product
SELECT MAX(Price) AS Highest_Price
FROM Products;

-- 8. Retrieve the Cheapest Product
SELECT MIN(Price) AS Lowest_Price
FROM Products;

-- 9. Retrieve Both Highest and Lowest Prices
SELECT
MAX(Price) AS Highest_Price,
MIN(Price) AS Lowest_Price
FROM Products;

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
USE Data_Digger;

DELETE FROM OrderDetails;

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity)
VALUES
(1,101,201,1),
(2,102,202,2),
(3,103,203,3),
(4,104,204,2),
(5,105,205,4),
(6,106,206,1),
(7,107,207,2),
(8,108,208,1),
(9,109,209,3);

SELECT * FROM OrderDetails
WHERE OrderID = 101;

-- 3. Calculate total revenue using SUM()
SELECT
SUM(OrderDetails.Quantity * Products.Price) AS Total_Revenue
FROM OrderDetails
JOIN Products
ON OrderDetails.ProductID = Products.ProductID;

-- 4. Retrieve the top 3 most ordered products
SELECT
p.ProductID,
p.ProductName,
SUM(od.Quantity) AS Total_Ordered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Ordered DESC
LIMIT 3;

-- 5. Count how many times a specific product has been sold
SELECT
ProductID,
COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 201
GROUP BY ProductID;

