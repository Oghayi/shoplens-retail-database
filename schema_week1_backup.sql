CREATE DATABASE shoplens;
CREATE TABLE customer(
customer_id INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
country VARCHAR(50),
sign_up_date DATE
); 

CREATE TABLE product(
product_id INT PRIMARY KEY,
product_name VARCHAR(50),
price NUMERIC(10,2)
);

ALTER TABLE product
ADD category VARCHAR(50);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,

    FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),

    FOREIGN KEY (product_id)
        REFERENCES product(product_id)
);
ALTER TABLE customer
ADD sex VARCHAR(1);






