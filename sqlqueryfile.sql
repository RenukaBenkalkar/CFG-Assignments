 -- Query File

--Display all customers
SELECT *
FROM customers;

-- Display all books
SELECT *
FROM books;

-- Find books that cost more than £20
SELECT title, author, price
FROM books
WHERE price > 20;

-- Find customers whose first name starts with 'S'
SELECT *
FROM customers
WHERE first_name LIKE 'S%';

-- Sort books from most expensive to cheapest
SELECT title, price
FROM books
ORDER BY price DESC;

-- Query to delete data
DELETE FROM orders
WHERE order_id = 8;

-- Aggregate functions
-- Calculate the average book price
SELECT AVG(price) AS Average-Book-Price
FROM books;

-- Calculate the total price
SELECT SUM(total_price) AS Total-Price
FROM orders;
