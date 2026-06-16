/*
Project: E-commerce Sales Analytics using SQL
Author: R. Dhanush Aditya
Objective: Analyze customer purchasing behavior, product performance,
and revenue trends using SQL to derive business insights.
*/
create database ecommerce_analytics;
use ecommerce_analytics;
create table customers(
	customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date date);
create table products(
	 product_id INT PRIMARY KEY,
     product_name VARCHAR(100),
     category VARCHAR(50),
     price DECIMAL(10,2));	
create table orders(
	 order_id INT PRIMARY KEY,
     customer_id INT,
     order_date DATE,
     
     FOREIGN KEY(customer_id)
     REFERENCES customers(customer_id));

create table order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id));
    
INSERT INTO customers VALUES
(1,'Dhanush','Bangalore','2024-01-15'),
(2,'Rahul','Mumbai','2024-02-10'),
(3,'Anjali','Delhi','2024-03-05'),
(4,'Priya','Chennai','2024-04-01'),
(5,'Karan','Hyderabad','2024-05-20');

INSERT INTO products VALUES
(101,'Laptop','Electronics',60000),
(102,'Mouse','Electronics',500),
(103,'Keyboard','Electronics',1200),
(104,'Headphones','Electronics',2500),
(105,'Office Chair','Furniture',7000);

INSERT INTO orders VALUES
(1001,1,'2024-06-01'),
(1002,2,'2024-06-02'),
(1003,1,'2024-06-05'),
(1004,3,'2024-06-08'),
(1005,5,'2024-06-10');

INSERT INTO order_items VALUES
(1,1001,101,1),
(2,1001,102,2),
(3,1002,103,1),
(4,1003,104,2),
(5,1004,105,1),
(6,1005,101,1);

SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_name,
    p.product_name,
    oi.quantity
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;


SELECT
    p.product_name,
    oi.quantity,
    p.price,
    oi.quantity * p.price AS revenue
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id;

SELECT
SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id;

SELECT
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

SELECT
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_name
HAVING total_spent > 10000;

SELECT
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spent,

    CASE
        WHEN SUM(oi.quantity * p.price) > 50000
        THEN 'High Value'

        WHEN SUM(oi.quantity * p.price) > 5000
        THEN 'Medium Value'

        ELSE 'Low Value'
    END AS customer_category

FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id

INNER JOIN order_items oi
ON o.order_id = oi.order_id

INNER JOIN products p
ON oi.product_id = p.product_id

GROUP BY c.customer_name;

SELECT *
FROM
(
    SELECT
        c.customer_name,
        SUM(oi.quantity * p.price) AS total_spent
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    INNER JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY c.customer_name
) customer_spending

WHERE total_spent >
(
    SELECT AVG(total_spent)
    FROM
    (
        SELECT
            SUM(oi.quantity * p.price) AS total_spent
        FROM customers c
        INNER JOIN orders o
            ON c.customer_id = o.customer_id
        INNER JOIN order_items oi
            ON o.order_id = oi.order_id
        INNER JOIN products p
            ON oi.product_id = p.product_id
        GROUP BY c.customer_name
    ) x
);

WITH customer_revenue AS
(
    SELECT
        c.customer_name,
        SUM(oi.quantity * p.price) AS total_spent
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    INNER JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY c.customer_name
)

SELECT *
FROM customer_revenue
ORDER BY total_spent DESC;

SELECT
    customer_name,
    total_spent,

    RANK() OVER
    (
        ORDER BY total_spent DESC
    ) AS customer_rank

FROM
(
    SELECT
        c.customer_name,
        SUM(oi.quantity * p.price) AS total_spent
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    INNER JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY c.customer_name
) x;



    







    
