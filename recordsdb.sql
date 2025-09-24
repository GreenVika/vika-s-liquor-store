-- =====================
-- create db  for VIKA'S LIQUOR STORE
-- =====================

DROP DATABASE IF EXISTS recordsdb;
CREATE DATABASE recordsdb;
USE recordsdb;

-- Drop tables in reverse dependency order to allow rerun
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Brands;
DROP TABLE IF EXISTS Suppliers;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Categories;

-- =====================
-- Categories 
-- =====================

CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

-- =====================
--  Suppliers
-- =====================
CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(150) NOT NULL,
    ContactName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(200)
);

-- =====================
-- Brands (linked to Categories)
-- =====================
CREATE TABLE Brands (
    BrandID INT AUTO_INCREMENT PRIMARY KEY,
    BrandName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- Prevent duplicate brand names within the same category
ALTER TABLE Brands ADD CONSTRAINT uq_brand_per_category UNIQUE (BrandName, CategoryID);

-- =====================
--  Products (linked to Brands and Suppliers)
-- =====================
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(150) NOT NULL,
    BrandID INT NOT NULL,
    SupplierID INT,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    StockQuantity INT DEFAULT 0 CHECK (StockQuantity >= 0),
    FOREIGN KEY (BrandID) REFERENCES Brands(BrandID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- Ensure product names are unique
ALTER TABLE Products ADD CONSTRAINT uq_product_name UNIQUE (ProductName);

-- =====================
--  Customers
-- =====================
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) UNIQUE,
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(200)
);

-- =====================
--  Employees
-- =====================
CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Position VARCHAR(50),
    HireDate DATE
);

-- =====================
--  Orders
-- =====================
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    EmployeeID INT NOT NULL,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- =====================
--  OrderDetails (junction for Orders ↔ Products)
-- =====================
CREATE TABLE OrderDetails (
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Categories (CategoryName) VALUES
('Whiskey'),
('Cognac'),
('Gin'),
('Vodka'),
('Soft Drinks'),
('Beer'),
('Tequila'),
('Vermouths'),
('Cocktails'),
('Liqueurs'),
('Wine'),
('Rum');

INSERT INTO Suppliers (SupplierName, ContactName, Phone, Email, Address) VALUES
('Liquor World Ltd', 'James Kariuki', '0712345678', 'james@liquorworld.com', 'Nairobi, Kenya'),
('Global Beverages', 'Ann Njoroge', '0722334455', 'ann@globalbev.com', 'Mombasa, Kenya'),
('Coca-Cola Distributors', 'Peter Mwangi', '0700111222', 'peter@cocacola.com', 'Kisumu, Kenya'),
('Keroche Breweries','Mercy Okoth','0701451269','okothmercy1@keroche.com','Nairobi, Kenya'),
('KWAL','Sonia Angela','0707137207','soniaangela@kwal.com','Nairobi, Kenya');


INSERT INTO Customers (FirstName, LastName, Phone, Email, Address) VALUES
('Brian', 'Otieno', '0711223344', 'brianotieno@gmail.com', 'Nairobi'),
('Lucy', 'Wambui', '0722333444', 'lucywambui@gmail.com', 'Mombasa'),
('Kelvin', 'Mwangi', '0733444555', 'kelvinmwangi@gmail.com', 'Kisumu'),
('Janet', 'Macheo','0700908565','janetmacheo@gmail.com','Ruaka'),
('Martin','Muriithi','0798643212','martinmuriithi@yahoo.com','Nairobi'),
('Sharon','Vivi','0113678208','sharonvivi@gmail.com','Nairobi'),
('Paul','Juma','0114762045','pauljuma@gmail.com','Kisumu'),
('Charles','Mumo','0765432102','charlesmumo@gmail.com','Nairobi'),
('James','Nganga','0722345678','jamesnganga@gmail.com','Ruaka'),
('Magdaline','Njambi','0786543217','maggienjambi1@yahoo.com','Nairobi');


INSERT INTO Employees (FirstName, LastName, Position, HireDate) VALUES
('Mary', 'Kamau', 'Cashier', '2023-06-15'),
('John', 'Mutiso', 'Salesperson', '2024-01-20'),
('Grace','Ndunge','Marketer','2023-05-16'),
('Erick','Mwangi','Accountant','2023-12-12'),
('Liz','Wayua','Records','2024-01-20');

-- ================================
-- 3. Insert Brands & Products
-- ================================
-- 1. Whiskey
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Jameson', 1),
('Jack Daniels', 1),
('Johnnie Walker', 1),
('Jim Beam', 1),
('Glenfiddich', 1);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Jameson Irish Whiskey 750ml', 1, 3800.00, 20),
('Jack Daniels 750ml', 2, 4500.00, 15),
('Johnnie Walker Red Label 750ml', 3, 2800.00, 25),
('Johnnie Walker Black Label 750ml', 3, 5000.00, 12),
('Jim Beam Bourbon 750ml', 4, 3500.00, 18),
('Glenfiddich 12 Years 750ml', 5, 6000.00, 10);

-- 2. Cognac
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Hennessy', 2),
('Remy Martin', 2),
('Camus', 2),
('Martell', 2);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Hennessy VS 750ml', 6, 7000.00, 10),
('Hennessy VSOP 750ml', 6, 15000.00, 5),
('Remy Martin VSOP 750ml', 7, 16000.00, 5),
('Camus VS 750ml', 8, 12000.00, 6),
('Martell VS 750ml', 9, 14000.00, 4);

-- 3. Gin
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Beefeater', 3),
('Bombay Sapphire', 3),
('Tanqueray', 3),
('Hendricks', 3),
('Gilbeys', 3);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Beefeater London Dry Gin 750ml', 10, 3000.00, 20),
('Bombay Sapphire 750ml', 11, 3500.00, 15),
('Tanqueray Gin 750ml', 12, 4000.00, 12),
('Hendricks Gin 750ml', 13, 6000.00, 8),
('Gilbeys Gin 750ml', 14, 2200.00, 30);

-- 4. Vodka
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Smirnoff', 4),
('Absolut', 4),
('Belvedere', 4),
('Grey Goose', 4);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Smirnoff Vodka 750ml', 15, 2200.00, 25),
('Absolut Vodka 750ml', 16, 2500.00, 20),
('Belvedere Vodka 750ml', 17, 6000.00, 10),
('Grey Goose Vodka 750ml', 18, 7000.00, 8);

-- 5. Soft Drinks
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Coca-Cola', 5),
('Fanta', 5),
('Sprite', 5),
('Novida', 5);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Coca-Cola 500ml', 19, 80.00, 100),
('Fanta 500ml', 20, 80.00, 80),
('Sprite 500ml', 21, 80.00, 70),
('Novida 500ml', 22, 100.00, 60);

-- 6. Beer
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Tusker', 6),
('Heineken', 6),
('Guinness', 6),
('Corona', 6);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Tusker Lager 500ml', 23, 350.00, 50),
('Heineken Lager 500ml', 24, 400.00, 40),
('Guinness Stout 500ml', 25, 380.00, 35),
('Corona 330ml', 26, 420.00, 25);

-- 7. Tequila
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Jose Cuervo', 7),
('Don Julio', 7),
('Camino', 7),
('Casamigos', 7);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Jose Cuervo 750ml', 27, 2500.00, 20),
('Don Julio Blanco 750ml', 28, 5000.00, 10),
('Camino Gold 750ml', 29, 2700.00, 15),
('Casamigos Blanco 750ml', 30, 5500.00, 8);

-- 8. Vermouths
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Martini', 8),
('Noilly Prat', 8),
('Dolin', 8);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Martini Rosso 750ml', 31, 1500.00, 20),
('Martini Bianco 750ml', 31, 1500.00, 15),
('Noilly Prat Dry 750ml', 32, 1800.00, 10),
('Dolin Blanc 750ml', 33, 2000.00, 12);

-- 9. Cocktails
INSERT INTO Brands (BrandName, CategoryID) VALUES
('House Cocktails', 9);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Margarita', 34, 800.00, 50),
('Pina Colada', 34, 1200.00, 40),
('Mojito', 34, 1000.00, 45),
('Sex on the Beach', 34, 1200.00, 30),
('Long Island Iced Tea', 34, 1500.00, 25);

-- 10. Liqueurs
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Amarula', 10),
('Baileys', 10),
('Sheridans', 10),
('Tequila Rose', 10);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Amarula Cream 750ml', 35, 2000.00, 20),
('Baileys Irish Cream 750ml', 36, 2500.00, 18),
('Sheridans 750ml', 37, 4500.00, 10),
('Tequila Rose 750ml', 38, 4000.00, 12);

-- 11. Wine
INSERT INTO Brands (BrandName, CategoryID) VALUES
('4th Street', 11),
('Cellar Cask', 11),
('Asconi', 11),
('Nederburg', 11);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('4th Street Sweet Red 750ml', 39, 1500.00, 25),
('Cellar Cask Sweet White 750ml', 40, 1700.00, 20),
('Asconi Moscato 750ml', 41, 3500.00, 15),
('Nederburg Rose 750ml', 42, 2800.00, 18);

-- 12. Rum
INSERT INTO Brands (BrandName, CategoryID) VALUES
('Captain Morgan', 12),
('Bacardi', 12),
('Malibu', 12);

INSERT INTO Products (ProductName, BrandID, UnitPrice, StockQuantity) VALUES
('Captain Morgan 750ml', 43, 2500.00, 20),
('Bacardi White Rum 750ml', 44, 4000.00, 15),
('Malibu Coconut Rum 750ml', 45, 3000.00, 12);

INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES
(1, 1, '2025-09-20 14:30:00'),
(2, 2, '2025-09-21 16:00:00'),
(3, 1, '2025-09-22 15:30:00'),
(4, 1, '2025-09-23 16:30:00'),
(5, 2, '2025-09-24 14:00:00'),
(6, 1, '2025-08-20 17:30:00'),
(7, 1, '2025-08-06 18:30:00'),
(8, 2, '2025-08-06 18:00:00'),
(9, 1, '2025-08-07 14:00:00'),
(10, 2, '2025-08-10 17:30:00');


INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice) VALUES
(1, 1, 2, 4500.00), -- Brian bought 2 Black Label
(1, 6, 5, 80.00),   -- Brian bought 5 Coca-Cola
(2, 4, 1, 2500.00), -- Lucy bought 1 Gordon's Gin
(3, 7, 6, 350.00),  -- Kelvin bought 6 Tuskers
(4, 9, 2, 12000.00),
(5, 8, 1, 15000.00),
(6, 11, 2, 2500.00),
(7, 14, 3, 800.00),
(8, 10, 2, 4000.00),
(9, 13, 4, 4000.00),
(10, 20, 2, 2500.00);

-- =====================
-- Queries
-- =====================
-- 1. List all products with Category and Brand

SELECT DISTINCT 
    c.CategoryName, b.BrandName, p.ProductName, p.UnitPrice, p.StockQuantity
FROM Products p
JOIN Brands b ON p.BrandID = b.BrandID
JOIN Categories c ON b.CategoryID = c.CategoryID
ORDER BY c.CategoryName, b.BrandName;

-- 2. Show all customers and their orders
SELECT 
    o.OrderID,
    CONCAT(cu.FirstName, ' ', cu.LastName) AS CustomerName,
    o.OrderDate
FROM Orders o
JOIN Customers cu ON o.CustomerID = cu.CustomerID;

-- 3. Top 3 selling products
SELECT 
    p.ProductName,
    SUM(od.Quantity) AS TotalSold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC
LIMIT 3;

-- 4. Total sales revenue per Category
SELECT 
    cat.CategoryName,
    SUM(od.Quantity * od.UnitPrice) AS Revenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
JOIN Brands b ON p.BrandID = b.BrandID
JOIN Categories cat ON b.CategoryID = cat.CategoryID
GROUP BY cat.CategoryName
ORDER BY Revenue DESC;

-- 5. Employee performance (orders handled)
SELECT 
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    COUNT(o.OrderID) AS OrdersHandled
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID;

-- 6. Stock check (products running low < 20 units)
SELECT 
    c.CategoryName,
    b.BrandName,
    p.ProductName,
    p.StockQuantity
FROM Products p
JOIN Brands b ON p.BrandID = b.BrandID
JOIN Categories c ON b.CategoryID = c.CategoryID
WHERE p.StockQuantity < 10;
