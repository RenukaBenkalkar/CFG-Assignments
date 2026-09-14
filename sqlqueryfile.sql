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

-- stored procedure to update book price

DROP PROCEDURE IF EXISTS updateBookPrice;
DELIMITER //
CREATE PROCEDURE updateBookPrice(IN book_id_to_change INT, IN new_price DECIMAL(8, 2))
BEGIN
	UPDATE books
	SET price = new_price
	WHERE book_id = book_id_to_change;
END //
DELIMITER ;

CALL updateBookPrice(1, 30.99);
SELECT * FROM books;

--more queries
-- Show the number of orders placed by each customer
SELECT
    customer_id,
    COUNT(order_id) AS number_of_orders
FROM orders
GROUP BY customer_id;

-- Show total money spent by each customer
SELECT
    customer_id,
    SUM(total_price) AS total_spent
FROM orders
GROUP BY customer_id;