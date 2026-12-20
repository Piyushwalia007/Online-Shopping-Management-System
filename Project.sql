Create database project
use project

--Online Shopping & Order Management System

CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    phone VARCHAR(15)
);


CREATE TABLE Categories
(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(200)
);


CREATE TABLE Products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,

    CONSTRAINT FK_Products_Categories
    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id),

    CONSTRAINT CHK_Product_Price
    CHECK (price > 0)
);


CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    status VARCHAR(30) DEFAULT 'Pending',

    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items
(
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT FK_Items_Orders
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    CONSTRAINT FK_Items_Products
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id),

    CONSTRAINT CHK_Item_Quantity
    CHECK (quantity > 0)
);


CREATE TABLE Payments
(
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30)
);


SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;



INSERT INTO Customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Jalandhar', '9876500001'),
(2, 'Aman Verma', 'aman@gmail.com', 'Amritsar', '9876500002'),
(3, 'Priya Singh', 'priya@gmail.com', 'Ludhiana', '9876500003'),
(4, 'Neha Gupta', 'neha@gmail.com', 'Chandigarh', '9876500004'),
(5, 'Rohit Kumar', 'rohit@gmail.com', 'Delhi', '9876500005'),
(6, 'Simran Kaur', 'simran@gmail.com', 'Jalandhar', '9876500006'),
(7, 'Karan Mehta', 'karan@gmail.com', 'Patiala', '9876500007'),
(8, 'Anjali Sharma', 'anjali@gmail.com', 'Amritsar', '9876500008'),
(9, 'Vikas Yadav', 'vikas@gmail.com', 'Delhi', '9876500009'),
(10, 'Pooja Verma', 'pooja@gmail.com', 'Ludhiana', '9876500010');


INSERT INTO Categories VALUES
(1, 'Electronics', 'Electronic devices'),
(2, 'Mobiles', 'Mobile phones'),
(3, 'Laptops', 'Portable computers'),
(4, 'Clothing', 'Fashion clothing'),
(5, 'Footwear', 'Shoes and footwear'),
(6, 'Books', 'Educational books'),
(7, 'Furniture', 'Home furniture'),
(8, 'Kitchen', 'Kitchen products'),
(9, 'Accessories', 'Electronic accessories'),
(10, 'Sports', 'Sports equipment');


INSERT INTO Products VALUES
(1, 'Samsung Mobile', 25000, 20, 2),
(2, 'HP Laptop', 55000, 15, 3),
(3, 'Wireless Mouse', 800, 50, 9),
(4, 'Bluetooth Headphones', 2000, 30, 1),
(5, 'Cotton Shirt', 1200, 40, 4),
(6, 'Running Shoes', 3500, 25, 5),
(7, 'Database Book', 650, 60, 6),
(8, 'Office Chair', 7500, 10, 7),
(9, 'Mixer Grinder', 4000, 18, 8),
(10, 'Cricket Bat', 2500, 12, 10),
(11, 'iPhone', 80000, 8, 2),
(12, 'Dell Laptop', 65000, 10, 3),
(13, 'Smart Watch', 5000, 22, 1),
(14, 'Formal Shoes', 2800, 16, 5),
(15, 'SQL Book', 900, 35, 6);



INSERT INTO Orders VALUES
(101, 1, '2026-01-05', 'Delivered'),
(102, 2, '2026-01-06', 'Pending'),
(103, 3, '2026-01-07', 'Delivered'),
(104, 4, '2026-01-08', 'Shipped'),
(105, 5, '2026-01-09', 'Delivered'),
(106, 6, '2026-01-10', 'Pending'),
(107, 7, '2026-01-11', 'Delivered'),
(108, 8, '2026-01-12', 'Shipped'),
(109, 9, '2026-01-13', 'Delivered'),
(110, 10, '2026-01-14', 'Pending'),
(111, 1, '2026-01-15', 'Delivered'),
(112, 2, '2026-01-16', 'Shipped');


INSERT INTO Order_Items VALUES
(1, 101, 1, 1),
(2, 102, 2, 1),
(3, 103, 3, 2),
(4, 104, 4, 1),
(5, 105, 5, 2),
(6, 106, 6, 1),
(7, 107, 7, 3),
(8, 108, 8, 1),
(9, 109, 9, 1),
(10, 110, 10, 2),
(11, 111, 11, 1),
(12, 112, 12, 1),
(13, 101, 13, 1),
(14, 103, 14, 2),
(15, 105, 15, 1);



INSERT INTO Payments VALUES
(1, 101, 30000, 'UPI', 'Paid'),
(2, 102, 55000, 'Card', 'Pending'),
(3, 103, 2400, 'UPI', 'Paid'),
(4, 104, 2000, 'Cash', 'Paid'),
(5, 105, 3300, 'Card', 'Paid'),
(6, 106, 3500, 'UPI', 'Pending'),
(7, 107, 1950, 'Cash', 'Paid'),
(8, 108, 7500, 'Card', 'Paid'),
(9, 109, 4000, 'UPI', 'Paid'),
(10, 110, 5000, 'Cash', 'Pending'),
(11, 111, 80000, 'Card', 'Paid'),
(12, 112, 65000, 'UPI', 'Paid');



SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;



-- COUNT RECORDS IN EACH TABLE

SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords FROM Customers
UNION ALL
SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments;


-- DDL and DML on Customers table

-- 1. SELECT: Display existing customer records

SELECT * FROM Customers;

-- 2. INSERT: Insert a new customer

INSERT INTO Customers
(customer_id, name, email, city, phone)
VALUES
(99, 'Mohit Sharma', 'mohit@gmail.com',
 'Jalandhar', '9876500099');

 -- Verify insertion

SELECT * FROM Customers WHERE customer_id = 99;


-- 3. UPDATE: Update customer city

UPDATE Customers
SET city = 'Ludhiana'
WHERE customer_id = 99;
-- Verify update

SELECT * FROM Customers WHERE customer_id = 99;


-- 4. DELETE: Delete the inserted customer

DELETE FROM Customers
WHERE customer_id = 99;


-- Verify deletion

SELECT * FROM Customers WHERE customer_id = 99;


-- 5. ALTER TABLE: Add a new column

ALTER TABLE Customers
ADD age INT;

-- Verify new column

SELECT * FROM Customers;


-- 6. UPDATE: Add age to customer records

UPDATE Customers
SET age = CASE customer_id
    WHEN 1 THEN 22
    WHEN 2 THEN 23
    WHEN 3 THEN 21
    WHEN 4 THEN 24
    WHEN 5 THEN 25
    WHEN 6 THEN 22
    WHEN 7 THEN 23
    WHEN 8 THEN 21
    WHEN 9 THEN 24
    WHEN 10 THEN 22
END;


-- 7. RENAME COLUMN: Rename city to customer_city

EXEC sp_rename
'Customers.city',
'customer_city',
'COLUMN';


-- Verify renamed column

SELECT * FROM Customers;


-- 8. RENAME TABLE: Rename Customers table

EXEC sp_rename
'Customers',
'Customer_Details';

-- Verify renamed table

SELECT * FROM Customer_Details;


-- 9. RENAME TABLE BACK: Restore original table name

EXEC sp_rename
'Customer_Details',
'Customers';

-- 10. RENAME COLUMN BACK

EXEC sp_rename
'Customers.customer_city',
'city',
'COLUMN';


-- Verify original structure

SELECT * FROM Customers;


-- 11. DROP COLUMN: Remove age column

ALTER TABLE Customers
DROP COLUMN age;

-- Verify column deletion

SELECT * FROM Customers;


--Nested subquery examples

-- Q1. Find products whose price is greater than average price.

SELECT product_name, price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);


-- Q2. Find the most expensive product.

SELECT product_name, price
FROM Products
WHERE price = (SELECT MAX(price) FROM Products);


-- Q3. Find customers who have placed orders.

SELECT name
FROM Customers
WHERE customer_id IN
(
    SELECT customer_id
    FROM Orders
);


-- Q4. Find products belonging to the Electronics category.

SELECT product_name, price
FROM Products
WHERE category_id =
(
    SELECT category_id
    FROM Categories
    WHERE category_name = 'Electronics'
);


-- Q5. Find customers who have placed orders
-- having a payment amount greater than 10000.

SELECT name
FROM Customers
WHERE customer_id IN
(
    SELECT customer_id
    FROM Orders
    WHERE order_id IN
    (
        SELECT order_id
        FROM Payments
        WHERE amount > 10000
    )
);

--correlated subqueries


-- Q1. Find products priced above the average
-- price of their own category.

SELECT p.product_name, p.price, p.category_id
FROM Products p
WHERE p.price >
(
    SELECT AVG(p2.price)
    FROM Products p2
    WHERE p2.category_id = p.category_id
);


-- Q2. Find customers having more than one order.

SELECT c.customer_id, c.name
FROM Customers c
WHERE
(
    SELECT COUNT(*)
    FROM Orders o
    WHERE o.customer_id = c.customer_id
) > 1;


-- Q3. Find the most expensive product in each category.

SELECT p.product_name, p.price, p.category_id
FROM Products p
WHERE p.price =
(
    SELECT MAX(p2.price)
    FROM Products p2
    WHERE p2.category_id = p.category_id
);


-- Q4. Find customers who have at least one
-- order with a payment amount greater than 10000.

SELECT c.customer_id, c.name
FROM Customers c
WHERE EXISTS
(
    SELECT 1
    FROM Orders o
    INNER JOIN Payments pm
    ON o.order_id = pm.order_id
    WHERE o.customer_id = c.customer_id
    AND pm.amount > 10000
);


-- Q5. Find products having stock greater than
-- the average stock of their category.

SELECT p.product_name, p.stock, p.category_id
FROM Products p
WHERE p.stock >
(
    SELECT AVG(CAST(p2.stock AS DECIMAL(10,2)))
    FROM Products p2
    WHERE p2.category_id = p.category_id
);


--aggregate function queries

SELECT SUM(amount) AS TotalRevenue
FROM Payments
WHERE payment_status = 'Paid';


-- Q3. AVG: Average product price

SELECT AVG(price) AS AveragePrice
FROM Products;


-- Q4. MAX and MIN: Highest and lowest product prices

SELECT
MAX(price) AS HighestPrice,
MIN(price) AS LowestPrice
FROM Products;


--Character functions

-- Q1. UPPER(): Convert customer names to uppercase

SELECT UPPER(name) AS UpperName
FROM Customers;


-- Q2. LOWER(): Convert customer names to lowercase

SELECT LOWER(name) AS LowerName
FROM Customers;


-- Q3. LEN(): Find length of customer names

SELECT name, LEN(name) AS NameLength
FROM Customers;


-- Q4. CONCAT(): Combine customer name and city

SELECT CONCAT(name, ' - ', city) AS CustomerDetails
FROM Customers;


-- Q5. SUBSTRING(): Extract first three characters

SELECT name, SUBSTRING(name, 1, 3) AS ShortName
FROM Customers;


-- Q6. LTRIM and RTRIM: Remove leading and trailing spaces

SELECT
LTRIM(RTRIM('   Online Shopping   ')) AS CleanText;


--Pattern matching queries


-- Q1. Names starting with A

SELECT *
FROM Customers
WHERE name LIKE 'A%';


-- Q2. Names ending with a

SELECT *
FROM Customers
WHERE name LIKE '%a';


-- Q3. Names containing 'an'

SELECT *
FROM Customers
WHERE name LIKE '%an%';


-- Q4. Names having A as the second character

SELECT *
FROM Customers
WHERE name LIKE '_a%';


-- Q5. Emails ending with gmail.com

SELECT *
FROM Customers
WHERE email LIKE '%gmail.com';


-- Q6. Names not starting with S

SELECT *
FROM Customers
WHERE name NOT LIKE 'S%';


--Stored procedures


-- PROCEDURE 1: INSERT CUSTOMER

CREATE PROCEDURE AddCustomer
    @id INT,
    @name VARCHAR(100),
    @email VARCHAR(100),
    @city VARCHAR(50),
    @phone VARCHAR(15)
AS
BEGIN
    INSERT INTO Customers
    (customer_id, name, email, city, phone)
    VALUES
    (@id, @name, @email, @city, @phone);

    PRINT 'Customer inserted successfully';
END;


-- EXECUTE PROCEDURE

EXEC AddCustomer
    99,
    'Mohit Sharma',
    'mohit@gmail.com',
    'Jalandhar',
    '9876500099';

-- VERIFY

SELECT * FROM Customers WHERE customer_id = 99;



-- PROCEDURE 2: UPDATE PRODUCT PRICE

CREATE PROCEDURE UpdateProductPrice
    @id INT,
    @new_price DECIMAL(10,2)
AS
BEGIN
    UPDATE Products
    SET price = @new_price
    WHERE product_id = @id;

    IF @@ROWCOUNT = 0
        PRINT 'Product not found';
    ELSE
        PRINT 'Product price updated successfully';
END;


-- EXECUTE PROCEDURE

EXEC UpdateProductPrice 1, 27000;

-- VERIFY

SELECT * FROM Products WHERE product_id = 1;


delete from Customers
where customer_id=99;

-- INNER JOIN
--Displays only matching records.

SELECT
    c.customer_id,
    c.name,
    o.order_id,
    o.order_date
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;




-- LEFT JOIN
--Displays all customers, including customers without orders.

SELECT
    c.customer_id,
    c.name,
    o.order_id
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;




-- RIGHT JOIN
--Displays all orders, including unmatched rows from the right table.

SELECT
    c.customer_id,
    c.name,
    o.order_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;




-- FULL OUTER JOIN
--Displays all matching and non-matching records from both tables.

SELECT
    c.customer_id,
    c.name,
    o.order_id
FROM Customers c
FULL OUTER JOIN Orders o
ON c.customer_id = o.customer_id;

-- APPLY CONSTRAINTS USING ALTER TABLE

-- 1. FOREIGN KEY CONSTRAINT

ALTER TABLE Payments
ADD CONSTRAINT FK_Payments_Orders
FOREIGN KEY (order_id)
REFERENCES Orders(order_id);


-- 2. CHECK CONSTRAINT
-- Payment amount must be greater than zero.

ALTER TABLE Payments
ADD CONSTRAINT CHK_Payment_Amount
CHECK (amount > 0);


-- 3. UNIQUE CONSTRAINT
-- Each order can have only one payment.

ALTER TABLE Payments
ADD CONSTRAINT UQ_Payment_Order
UNIQUE (order_id);


-- 4. DEFAULT CONSTRAINT

ALTER TABLE Payments
ADD CONSTRAINT DF_Payment_Status
DEFAULT 'Pending' FOR payment_status;


-- 5. NOT NULL CONSTRAINT
-- Payment amount cannot be NULL.

ALTER TABLE Payments
ALTER COLUMN amount DECIMAL(10,2) NOT NULL;


-- Database analysis

-- 1. TOTAL CUSTOMERS

SELECT COUNT(*) AS TotalCustomers
FROM Customers;


-- 2. TOTAL PRODUCTS

SELECT COUNT(*) AS TotalProducts
FROM Products;


-- 3. TOTAL ORDERS

SELECT COUNT(*) AS TotalOrders
FROM Orders;


-- 4. TOTAL REVENUE FROM PAID PAYMENTS

SELECT SUM(amount) AS TotalRevenue
FROM Payments
WHERE payment_status = 'Paid';


-- 5. CITY-WISE CUSTOMER COUNT

SELECT city, COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY city
ORDER BY TotalCustomers DESC;


-- 6. CATEGORY-WISE PRODUCT COUNT

SELECT
    c.category_name,
    COUNT(p.product_id) AS TotalProducts
FROM Categories c
LEFT JOIN Products p
ON c.category_id = p.category_id
GROUP BY c.category_name;


-- 7. MOST EXPENSIVE PRODUCTS

SELECT TOP 5 product_name, price
FROM Products
ORDER BY price DESC;


-- 8. PAYMENT METHOD ANALYSIS

SELECT
    payment_method,
    COUNT(*) AS TotalTransactions,
    SUM(amount) AS TotalAmount
FROM Payments
WHERE payment_status = 'Paid'
GROUP BY payment_method;


-- 9. ORDER STATUS ANALYSIS

SELECT status, COUNT(*) AS TotalOrders
FROM Orders
GROUP BY status;


-- 10. CUSTOMER-WISE ORDER COUNT

SELECT
    c.name,
    COUNT(o.order_id) AS TotalOrders
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY TotalOrders DESC;