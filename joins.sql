USE northwind;

-- 1. List the product id, product name, unit price and category name of all products.
-- Order by category name and within that, by product name.
SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM products
INNER JOIN categories ON products.CategoryID = categories.CategoryID
ORDER BY CategoryName ASC, ProductName ASC;

-- 2. List the product id, product name, unit price and supplier name of all products
-- that cost more than $75. Order by product name.
SELECT ProductID, ProductName, UnitPrice, CompanyName AS SupplierName
FROM products
INNER JOIN suppliers ON products.SupplierID = suppliers.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName ASC;

-- 3. List the product id, product name, unit price, category name, and supplier name
-- of every product. Order by product name.
SELECT ProductID, ProductName, UnitPrice, CategoryName, CompanyName AS SupplierName
FROM products
INNER JOIN categories ON products.CategoryID = categories.CategoryID
INNER JOIN suppliers ON products.SupplierID = suppliers.SupplierID
ORDER BY ProductName ASC;
