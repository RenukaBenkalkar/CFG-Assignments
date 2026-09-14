-- Create Database bookstore
CREATE DATABASE bookstore;

-- Use Database
USE bookstore;

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city varchar(20)
);


-- Books table
CREATE TABLE books (
    book_id INT  PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    stock_quantity INT NOT NULL,
    CHECK (stock_quantity >= 0)
);


-- Orders table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT,
    customer_id INT NOT NULL,
    book_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity INT NOT NULL,
    total_price DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    CHECK (quantity > 0)
);

-- Insert Data in customers table
INSERT INTO customers (customer_id,first_name, last_name, email,city)
VALUES
(1,'Anna', 'Clark', 'Anna.Clark@email.com', 'London'),
(2,'Sarah', 'Lee', 'sarah.lee@email.com', 'Manchester'),
(3,'Michael', 'Brown', 'michael.brown@email.com','Leeds'),
(4,'Emily', 'Davis', 'emily.davis@email.com', 'London'),
(5,'Daniel', 'Wilson', 'daniel.wilson@email.com', 'Birmingham'),
(6,'Olivia', 'Taylor', 'olivia.taylor@email.com', 'Brighton'),
(7,'James', 'Anderson', 'james.anderson@email.com', 'Hull'),
(8,'Sophia', 'Thomas', 'sophia.thomas@email.com', 'Leeds');

-- Insert Data in books table
INSERT INTO books (book_id,title, author, price, stock_quantity)
VALUES
(1,'Harry Potter', 'J.K Rowling', 14.99, 25),
(2,'The Road HomeL', 'Rose Tremain', 29.99, 15),
(3,'The Silent Forest', 'Anna White', 12.50, 30),
(4,'Future Technology', 'Mark Wilson', 24.99, 20),
(5,'Ocean Adventure', 'Laura Brown', 18.75, 12),
(6,'Mystery at Midnight', 'James Clark', 16.99, 18),
(7,'The Children Act', 'Ian McEwan', 32.50, 10),
(8,'Strange Meeting', 'Susan Hill', 11.99, 22);

-- Insert Data in orders table
INSERT INTO orders (customer_id, book_id, order_date, quantity, total_price)
VALUES
(1, 2, '2026-08-01', 1, 29.99),
(2, 1, '2026-08-02', 2, 29.98),
(3, 4, '2026-08-03', 1, 24.99),
(4, 3, '2026-08-04', 3, 37.50),
(5, 7, '2026-08-05', 1, 32.50),
(6, 5, '2026-08-06', 2, 37.50),
(7, 6, '2026-08-07', 1, 16.99),
(8, 8, '2026-08-08', 2, 23.98);

-- Display all customers
SELECT *
FROM customers;

-- Display all books
SELECT *
FROM books;

