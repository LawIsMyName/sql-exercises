USE northwind;

-- 1. What is the name of the table that holds the items Northwind sells?
SELECT ProductName
FROM products;

-- 2. Write a query to list the product id, product name, and unit price of every
-- product.
SELECT ProductID, ProductName, UnitPrice
FROM products;

-- 3. Write a query to list the product id, product name, and unit price of every
-- Except this time, sort them in ascending order by price.
SELECT ProductID, ProductName, UnitPrice
FROM products ORDER BY UnitPrice;

-- 4. What are the products that we carry where the unit price is $7.50 or less?
SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE UnitPrice <= 7.50;

-- 5. What are the products that we carry where we have at least 100 units on hand?
SELECT ProductID, ProductName, UnitsInStock, UnitPrice
FROM products 
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- 6. What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price. If two or more have the same price, list
-- those in ascending order by product name.
SELECT ProductID, ProductName, UnitsInStock, UnitPrice
FROM products 
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName ASC;

-- 7. What are the products that we carry where we have no units on hand, but 1 or
-- more units of them on backorder? Order them by product name.
SELECT ProductID, ProductName, UnitsInStock, UnitPrice, UnitsOnOrder
FROM products 
WHERE UnitsOnOrder >=1 AND UnitsInStock = 0
ORDER BY UnitPrice DESC, ProductName ASC;

-- 8. What is the name of the table that holds the types (categories) of the items
-- Northwind sells?

-- The categories table  holds the types of items in northwind sellsCategoryID

-- 9. Write a query that lists all of the columns and all the rows of the categories table.
-- What is the category id of seafood?
SELECT *
FROM categories;

-- 10. Examine the Products table. How does it identify the type (category) of each item
-- sold? Write a query to list all of the seafood items we carry.

-- the products table identifies each item's category using categoryID 
SELECT *
FROM products
WHERE CategoryID = 8;

-- 11. What are the first and last names of all of the Northwind employees?
SELECT FirstName, LastName 
FROM employees; 

-- 12. What employees have "manager" in their titles?
SELECT FirstName, LastName, Title
FROM employees
WHERE Title LIKE '%manager%';

-- 13. List the distinct job titles in employees.
SELECT DISTINCT Title
FROM employees;

-- 14. What employees have a salary that is between $2000 and $2500?
SELECT FirstName, LastName, Salary
FROM employees
WHERE Salary BETWEEN 2000 AND 2500;

-- 15. List all the information about all of Northwind's suppliers.
SELECT *
FROM suppliers;

-- 16. Examine the Products table. How do you know what supplier supplies each
-- product? Write a query to list all the items that "Tokyo Traders" supplies to
-- Northwind
SELECT *
FROM suppliers
WHERE CompanyName = 'Tokyo Traders';

SELECT *
FROM products
WHERE SupplierID = 4;
