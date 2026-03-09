-- Active: 1772171857525@@127.0.0.1@5432@bookstore_db@public
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    author VARCHAR(50) NOT NULL,
    price NUMERIC NOT NULL CHECK (price >= 0),
    stock NUMERIC NOT NULL,
    published_year INTEGER
)

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
)

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers (id),
    book_id INTEGER REFERENCES books (id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)

INSERT INTO
    books (
        id,
        title,
        author,
        price,
        stock,
        published_year
    )
VALUES (
        1,
        'The Pragmatic Programmer',
        'Andrew Hunt',
        40.00,
        10,
        1999
    ),
    (
        2,
        'Clean Code',
        'Robert C. Martin',
        35.00,
        5,
        2008
    ),
    (
        3,
        'You Don''t Know JS',
        'Kyle Simpson',
        30.00,
        8,
        2014
    ),
    (
        4,
        'Refactoring',
        'Martin Fowler',
        50.00,
        3,
        1999
    ),
    (
        5,
        'Database Design Principles',
        'Jane Smith',
        20.00,
        0,
        2018
    );

INSERT INTO
    customers (name, email, joined_date)
VALUES (
        'Alice',
        'alice@email.com',
        '2023-01-10'
    ),
    (
        'Bob',
        'bob@email.com',
        '2022-05-15'
    ),
    (
        'Charlie',
        'charlie@email.com',
        '2023-06-20'
    );

INSERT INTO
    orders (
        customer_id,
        book_id,
        quantity,
        order_date
    )
VALUES (1, 2, 1, '2024-03-10'),
    (2, 1, 1, '2024-02-20'),
    (1, 3, 2, '2024-03-05');

SELECT * FROM books;

SELECT * FROM customers;

SELECT * FROM orders;

-- 1️⃣ Find books that are out of
SELECT * FROM books WHERE stock = 0;

-- 2️⃣ Retrieve the most expensive book in the store.
SELECT * FROM books WHERE price = ( SELECT max(price) FROM books );

-- 3️⃣ Find the total number of orders placed by each customer.
SELECT name, count("orders".id)
FROM customers
    JOIN orders ON customers.id = "orders".customer_id
GROUP BY
    name;

-- 4️⃣ Calculate the total revenue generated from book sales.
SELECT SUM(BOOKS.price) AS total_revenue
FROM books
    JOIN orders ON books.id = orders.book_id;

-- 5️⃣ List all customers who have placed more than one order.
SELECT customers.name, SUM(orders.quantity) AS total_quantity
FROM customers
    JOIN orders ON customers.id = orders.customer_id
GROUP BY
    customers.name
HAVING
    SUM(orders.quantity) > 1;

-- 6️⃣ Find the average price of books in the store.
SELECT round(avg(price), 2) as avg_book_price FROM books;

-- 7️⃣ Increase the price of all books published before 2000 by 10%.
UPDATE books
SET price = price * 1.10
WHERE published_year < 2000;

SELECT * FROM books

-- 8️⃣ Delete customers who haven't placed any orders.
DELETE FROM customers
WHERE id NOT IN (SELECT customer_id FROM orders);

SELECT * FROM customers