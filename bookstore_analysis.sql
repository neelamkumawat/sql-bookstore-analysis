DROP TABLE IF EXISTS books;

--Create Books Table
CREATE TABLE books( 
book_id SERIAL PRIMARY KEY,
title VARCHAR(50),
author VARCHAR(50),
genre VARCHAR(50),
published_year INTEGER ,
price NUMERIC(10,2),
stock INTEGER 
);

--Import books table
--Well here book title is greater then 50 so we need to alter the coulumn type
ALTER TABLE books
ALTER COLUMN title TYPE VARCHAR(100);
SELECT * FROM books;

--Now Import the book table ( its done)
CREATE TABLE customers(
customer_id SERIAL PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100),
phone INTEGER ,
city VARCHAR(100),
country VARCHAR(100)
);

--Import the customer table (its done)
SELECT * FROM customers;

--Create orders table
CREATE TABLE orders(
order_id SERIAL PRIMARY KEY,
customer_id INTEGER,
book_id INTEGER,
order_date DATE,
quantity INTEGER,
total_amount NUMERIC(10,2)
);

--Import orders table (its done)
SELECT * FROM orders;


-------------------------------BASIC QUERIES--------------------------------

--Q.1 Retrieve all books in the fiction genre.
Select title,genre FROM books
Where genre = 'Fantasy';

--Q.2 Find books published after the year 1950.
SELECT title, published_year FROM books
WHERE published_year >1950;

--Q.3 List all customers from the Canada.
SELECT * FROM customers
WHERE country = 'Canada';

--Q.4 Show orders placed in November2023.
SELECT * FROM orders
WHERE order_date  BETWEEN '2023-11-01' AND '2023-11-30' 
ORDER BY order_date ASC;

--Q.5 Retrieve the total stock of books avaliable.
SELECT SUM(stock) AS available_books FROM books;

--Q.6 Find the details of the most expensive books.
SELECT * FROM books 
ORDER BY price ASC
LIMIT 10;

--Q.7 Show all customers who order more than 1 quantity of books.
SELECT *
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.quantity >1;

--Q.8 Retrive all orders where total amount exceed $20.
SELECT * FROM orders
WHERE total_amount> 20;

--Q.9 List all genre avaliable in books table.
SELECT DISTINCT genre FROM books;

--Q.10 Find the book with the lowest stocks.
SELECT *
FROM books
ORDER BY stock ASC
LIMIT 1;

--Q.11 Calculate the total revenue generated from all orders.
SELECT SUM(total_amount) as revenue from orders;

SELECT * FROM books;
SELECT * FROM customers;
Select * FROM orders;
-------------------------------------ADVANCED QUESTION--------------------------------

--Q.1 Retrive the total number of books sold for each genre.
SELECT b.genre , SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
ON o.book_id = b.book_id
GROUP BY b.genre;

--Q.2 Find the average price of books in fantasy genre.
SELECT AVG(price) FROM books
WHERE genre = 'Fantasy' ;

--Q.3 List customers who have placed at least 2 oreder.
SELECT o.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY o.customer_id , c.name
HAVING COUNT(order_id)>=2
ORDER BY order_count ASC;

--Q.4 Find the Most frequently order book.
SELECT b.title, b.author,
       SUM(o.quantity) AS total_quantity
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.author
ORDER BY total_quantity DESC
LIMIT 5;

--Q.5 Show the top 3 most expensive book of fantsy genre.
SELECT * FROM books 
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;

--Q.6 Retrive the total quantity of books sold by each author.
SELECT b.author , SUM(o.quantity )
FROM books b
Join orders o
ON b.book_id = o.book_id
GROUP BY b.author;

--Q.7 List the city where customers who spent over $30 are located.
SELECT DISTINCT c.city , o.total_amount 
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE total_amount> 30;

--Q.8 Find the customer who spent the most on ordre.
SELECT c.customer_id, c.name , SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customerS c
ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

--Q.9 Calculate the stock remaing after fulfilling the orders.
SELECT b.book_id, b.title, b.stock,  
COALESCE(SUM(o.quantity),0) AS order_quantity,
b.stock-COALESCE(SUM(o.quantity),0) AS remaining_quantity
FROM books b
LEFT JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;





