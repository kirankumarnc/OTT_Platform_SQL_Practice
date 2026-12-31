-- data creation
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(20),
    Price DECIMAL(10,2)
);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
(1, 'iPhone 14', 'Mobile', 70000),
(2, 'Samsung Galaxy', 'Mobile', 55000),
(3, 'OnePlus 12', 'Mobile', 45000),
(4, 'HP Laptop', 'Laptop', 60000),
(5, 'Dell Laptop', 'Laptop', 65000),
(6, 'Lenovo Laptop', 'Laptop', 50000);

/*
1. product_analysis
-- Show products that are cheaper than other products in the same category
-- Write a SQL query to list, within each category, all products that are cheaper than other products in 
	the same category. 
-- For each pair, show product names, their prices, and the price difference.
*/
SELECT 
	p1.ProductID,
    p1.Category,
    p1.ProductName AS cheaper_product,
    p2.ProductName AS costlier_product,
    p1.Price AS cheaper_price,
    p2.Price AS costlier_price,
    (p2.Price - p1.Price) AS PriceDifference
FROM products AS p1
JOIN products AS p2
	ON p1.Category = p2.Category
WHERE p1.Price < p2.Price;

-- For each pair, show product names, their prices, and the price difference.
SELECT 
    p1.ProductName AS CheaperProduct,
    p2.ProductName AS CostlierProduct,
    p1.Category,
    p1.Price AS CheaperPrice,
    p2.Price AS CostlierPrice,
	ABS(p1.Price - p2.Price) AS PriceDifference
FROM Products AS p1
JOIN Products AS p2
     ON p1.Category = p2.Category
    AND p1.Price < p2.Price;

/*
Requirement: Find Which Product is Cheaper When Comparing Across All Products
	Write a SQL query to compare every pair of products from the Products table. 
	For each pair, display both product names, their prices, the cheaper product, 
    and the price difference (without repeating pairs or comparing a product with itself).
*/
SELECT 
	p1.ProductID,
    p1.ProductName AS product_1,
    p2.ProductName AS product_2,
    p1.Category AS category_1,
    p2.Category AS category_2,
    p1.Price AS price_1,
    p2.Price AS price_2,
    CASE
		WHEN p1.Price < p2.Price THEN p1.ProductName
        ELSE p2.ProductName
	END AS cheaper_product,
	ABS(p1.Price - p2.Price) AS price_difference
FROM Products AS p1
CROSS JOIN products AS p2
WHERE p1.ProductID < p2.ProductID;
