CREATE DATABASE FoodCompanyDB;
GO

USE FoodCompanyDB;
GO
---------------
CREATE TABLE Distributors (
    DistributorID INT PRIMARY KEY,
    DistributorName NVARCHAR(100),
    City NVARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    UnitPrice DECIMAL(10,2)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    DistributorID INT,
    ProductID INT,
    Quantity INT,
    SaleDate DATE
);
--------
SELECT * FROM Distributors;
SELECT * FROM Products;
SELECT * FROM Sales;
--------
INSERT INTO Distributors VALUES
(1,N'شركة الأمل الغذائية',N'صنعاء'),
(2,N'مؤسسة الخير للتوزيع',N'عدن'),
(3,N'مجموعة اليمن للتجارة',N'تعز'),
(4,N'توزيع الحديدة الغذائي',N'الحديدة'),
(5,N'شركة النجاح للتجارة',N'إب'),
(6,N'مؤسسة التقدم',N'صنعاء'),
(7,N'مجموعة السلام',N'عدن'),
(8,N'توزيع الأفق',N'تعز'),
(9,N'شركة البركة',N'الحديدة'),
(10,N'مؤسسة الهدى',N'إب');
-----------
INSERT INTO Products VALUES
(1,N'دقيق القمح',N'الحبوب',1800),
(2,N'أرز بسمتي',N'الحبوب',2000),
(3,N'سكر أبيض',N'محليات',800),
(4,N'زيت طبخ',N'زيوت',300),
(5,N'حليب مجفف',N'ألبان',400),
(6,N'صلصة طماطم',N'معلبات',150),
(7,N'شاي',N'مشروبات',399),
(8,N'قهوة',N'مشروبات',100),
(9,N'ملح صناعي',N'توابل',50),
(10,N'خميرة خبز',N'مخبوزات',100);
---------------
INSERT INTO Sales VALUES
(1,1,1,10,'2026-01-01'),
(2,2,2,8,'2026-01-02'),
(3,3,3,20,'2026-01-03'),
(4,4,4,15,'2026-01-04'),
(5,5,5,12,'2026-01-05'),

(6,6,6,25,'2026-01-06'),
(7,7,7,18,'2026-01-07'),
(8,8,8,30,'2026-01-08'),
(9,9,9,40,'2026-01-09'),
(10,10,10,22,'2026-01-10'),

(11,1,2,14,'2026-01-11'),
(12,2,3,16,'2026-01-12'),
(13,3,4,10,'2026-01-13'),
(14,4,5,9,'2026-01-14'),
(15,5,6,20,'2026-01-15'),

(16,6,7,22,'2026-01-16'),
(17,7,8,6,'2026-01-17'),
(18,8,9,28,'2026-01-18'),
(19,9,10,35,'2026-01-19'),
(20,10,1,12,'2026-01-20'),

(21,1,3,18,'2026-01-21'),
(22,2,4,11,'2026-01-22'),
(23,3,5,7,'2026-01-23'),
(24,4,6,19,'2026-01-24'),
(25,5,7,21,'2026-01-25'),

(26,6,8,5,'2026-01-26'),
(27,7,9,26,'2026-01-27'),
(28,8,10,33,'2026-01-28'),
(29,9,1,15,'2026-01-29'),
(30,10,2,18,'2026-01-30'),

(31,1,4,10,'2026-02-01'),
(32,2,5,8,'2026-02-02'),
(33,3,6,22,'2026-02-03'),
(34,4,7,19,'2026-02-04'),
(35,5,8,7,'2026-02-05'),

(36,6,9,25,'2026-02-06'),
(37,7,10,30,'2026-02-07'),
(38,8,1,14,'2026-02-08'),
(39,9,2,16,'2026-02-09'),
(40,10,3,12,'2026-02-10'),

(41,1,5,9,'2026-02-11'),
(42,2,6,24,'2026-02-12'),
(43,3,7,18,'2026-02-13'),
(44,4,8,6,'2026-02-14'),
(45,5,9,27,'2026-02-15'),

(46,6,10,32,'2026-02-16'),
(47,7,1,13,'2026-02-17'),
(48,8,2,15,'2026-02-18'),
(49,9,3,17,'2026-02-19'),
(50,10,4,11,'2026-02-20');
--------------
SELECT * FROM Sales;
--------------
SELECT
    s.SaleID,
    d.DistributorName,
    d.City,
    p.ProductName,
    p.Category,
    s.Quantity,
    p.UnitPrice,
    (s.Quantity * p.UnitPrice) AS TotalSales,
    s.SaleDate
FROM Sales s
JOIN Distributors d ON s.DistributorID = d.DistributorID
JOIN Products p ON s.ProductID = p.ProductID;
------
SELECT             --إجمالي المبيعات (Total Sales)
    SUM(s.Quantity * p.UnitPrice) AS TotalSales
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID;
------
SELECT TOP 1         --أفضل منتج مبيعًا (Top Product)
    p.ProductName,
    SUM(s.Quantity) AS TotalQuantity
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalQuantity DESC;
------
SELECT TOP 1       --أفضل عميل (Top Distributor)
    d.DistributorName,
    SUM(s.Quantity * p.UnitPrice) AS TotalSales
FROM Sales s
JOIN Distributors d ON s.DistributorID = d.DistributorID
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY d.DistributorName
ORDER BY TotalSales DESC;
------
SELECT        --المبيعات حسب المدينة
    d.City,
    SUM(s.Quantity * p.UnitPrice) AS TotalSales
FROM Sales s
JOIN Distributors d ON s.DistributorID = d.DistributorID
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY d.City
ORDER BY TotalSales DESC;
------
