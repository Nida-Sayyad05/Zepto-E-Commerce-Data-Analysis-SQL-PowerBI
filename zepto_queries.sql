--ALTER TABLE dbo.zepto
--ADD sku_id INT IDENTITY(1,1) PRIMARY KEY;

--data exploration

--count of rows
SELECT COUNT(*) 
FROM dbo.zepto;

--sample data
SELECT TOP (10) *
FROM dbo.zepto ;

--null values
SELECT * FROM dbo.zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

--different product categories
SELECT DISTINCT category
FROM dbo.zepto
ORDER BY category;

--products in stock vs out of stock
SELECT outOfStock, COUNT(sku_id) as total_orders
FROM dbo.zepto
GROUP BY outOfStock;

--product names present multiple times
SELECT name, COUNT(sku_id) 
FROM dbo.zepto
GROUP BY name
HAVING COUNT(sku_id) >1 
ORDER BY COUNT(sku_id) DESC ;

--data cleaning

--products with price = 0
SELECT * FROM dbo.zepto
WHERE mrp = 0 OR discountedSellingPrice = 0 ;

--DELETE FROM zepto
--WHERE mrp = 0;

--convert paise to rupees
--UPDATE dbo.zepto
--SET mrp = mrp / 100.0,
--discountedSellingPrice = discountedSellingPrice / 100.0;

SELECT mrp, discountedSellingPrice FROM dbo.zepto;

--data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.
 SELECT DISTINCT TOP (10) name, mrp, discountPercent
 FROM dbo.zepto
 ORDER BY discountpercent DESC;

 --Q2.What are the Products with High MRP but Out of Stock
 SELECT DISTINCT name,mrp
 FROM zepto
 WHERE outOfStock = 'TRUE' and mrp > 300
 ORDER BY mrp DESC;

 --Q3.Calculate Estimated Revenue for each category
 SELECT category , SUM(discountedSellingPrice*availableQuantity) as total_revenue
 FROM dbo.zepto 
 GROUP BY category 
 ORDER BY total_revenue;

 -- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent
FROM dbo.zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT TOP (5) category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM dbo.zepto
GROUP BY category
ORDER BY avg_discount DESC;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM dbo.zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

--Q7.Group the products into categories like Low, Medium, Bulk.
SELECT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'low'
     WHEN weightInGms > 5000 THEN 'medium'
     ELSE 'bulk'
     END as weight_category
FROM dbo.zepto;

--Q8.What is the Total Inventory Weight Per Category 
SELECT category,
SUM(CAST(weightInGms AS BIGINT)*availableQuantity) as total_weight
FROM dbo.zepto
GROUP BY category
ORDER BY total_weight





    

