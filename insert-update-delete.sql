USE northwind;


-- 1. Add a new supplier.
DESCRIBE suppliers;

INSERT INTO suppliers (CompanyName, ContactName, City, Country)
VALUES ('Breadwinner Foods', 'John Smith', 'Joliet', 'USA');

SELECT LAST_INSERT_ID();

-- 2. Add a new product provided by that supplier
INSERT INTO products (ProductName, SupplierID, CategoryID, UnitPrice, UnitsInStock)
VALUES ('Garlic Bread', 30, 5, 10.00, 50);


-- 3. List all products and their suppliers.
SELECT ProductName, CompanyName
FROM products
JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;

-- 5. List the products and prices of all products from that supplier.
SELECT ProductName, UnitPrice
FROM products
WHERE SupplierID = 30;

-- 6. Delete the new product.
DELETE FROM products
WHERE ProductID = 78;

-- 7. Delete the new supplier.
START TRANSACTION;

DELETE FROM suppliers
WHERE SupplierID = 30;

SELECT * FROM products
WHERE SupplierID = 30;

COMMIT;

-- 8. List all products.
SELECT *
FROM products;

-- 9. List all suppliers.
SELECT *
FROM suppliers;