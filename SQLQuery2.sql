CREATE DATABASE DATA;
USE DATA;

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(255),
    URL NVARCHAR(MAX),
    Price FLOAT,
    Review INT,
    Rating FLOAT,
    Category NVARCHAR(100)
)
select * from Products;


-- AVERAGE RATING PER CATEGORY
SELECT 
    Category,
    AVG(Rating) AS AverageRating
FROM Products
GROUP BY Category
ORDER BY AverageRating DESC;

---Top 5 Reviewed Items per Category--
SELECT *
FROM (
    SELECT 
        ProductName,
        Category,
        Review,
        ROW_NUMBER() OVER (PARTITION BY Category ORDER BY Review DESC) AS rn
    FROM Products
) AS t
WHERE rn <= 5
ORDER BY Category, Review DESC;


--Average Price per Category
SELECT 
    Category,
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category
ORDER BY AveragePrice DESC;

--Best Value Products per 
SELECT *
FROM (
    SELECT 
        ProductName,
        Category,
        Price,
        Rating,
        (Rating / NULLIF(Price, 0)) AS ValueScore,
        ROW_NUMBER() OVER (PARTITION BY Category ORDER BY (Rating / NULLIF(Price, 0)) DESC) AS rn
    FROM Products
) AS t
WHERE rn = 1;

--Average Reviews per Category
SELECT 
    Category,
    AVG(Review) AS AvgReviewCount
FROM Products
GROUP BY Category
ORDER BY AvgReviewCount DESC;
