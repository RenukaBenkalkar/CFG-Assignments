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

-- Join customers and orders
SELECT
    orders.order_id,
    customers.first_name,
    customers.last_name,
    orders.order_date,
    orders.quantity,
    orders.total_price
FROM orders
JOIN customers
    ON orders.customer_id = customers.customer_id;


-- Join orders, customers and books
SELECT
    orders.order_id,
    CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,
    books.title,
    orders.quantity,
    orders.total_price
FROM orders
JOIN customers
    ON orders.customer_id = customers.customer_id
JOIN books
    ON orders.book_id = books.book_id; 

-- Additional aggregate query: Find the most expensive book
SELECT MAX(price) AS highest_book_price
FROM books;   

-- Count the number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Stored procedure to display all customers
DELIMITER //

CREATE PROCEDURE getAllCustomers()
BEGIN
	SELECT * FROM customers;
END //

DELIMITER ;

CALL getAllCustomers(); 
