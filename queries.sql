-- Display all customers
SELECT * FROM customer;

-- Display all products
SELECT * FROM product;

-- Display all orders
SELECT * FROM orders;

-- Find all customers who live in Ibadan
SELECT *
FROM customer
WHERE city = 'ibadan';

-- Find the five most expensive products
SELECT *
FROM product
ORDER BY price DESC
LIMIT 5;

-- Find all products in the Fashion category
SELECT *
FROM product
WHERE category = 'Fashion';

-- Display orders with customer information

SELECT orders.order_id, customer.first_name, customer.last_name, orders.product_id,
orders.quantity, orders.order_date 
FROM orders
JOIN customer
ON customer.customer_id = orders.customer_id;

-- Calculate the total value of each order
SELECT orders.order_id, orders.product_id, orders.quantity, product.price,
orders.quantity * product.price AS line_total
FROM orders
JOIN product
ON product.product_id = orders.product_id;

-- Count the number of orders placed by each customer
SELECT customer_id,
COUNT(order_id) AS number_of_orders
FROM orders
GROUP BY customer_id;

-- Calculate total sales for each product
SELECT product.product_id, product.product_name,
SUM(orders.quantity) AS total_quantity_sold,
SUM(orders.quantity * product.price) AS total_sales
FROM product
JOIN orders
ON orders.product_id = product.product_id
GROUP BY product.product_id, product.product_name;

-- Calculate the total quantity of products sold in each product category
SELECT product.category,
SUM(orders.quantity) AS total_quantity
FROM product
JOIN orders
ON orders.product_id = product.product_id
GROUP BY product.category;

