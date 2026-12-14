CREATE DATABASE dominos_store;

USE dominos_store;


CREATE TABLE customers (
    custid INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone BIGINT NOT NULL,
    address VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    postal_code INT NOT NULL,
    PRIMARY KEY (custid)
);

CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    ingredients TEXT NOT NULL,
    PRIMARY KEY (pizza_type_id)
);

CREATE TABLE pizzas (
    pizza_id VARCHAR(50) NOT NULL,
    pizza_type_id VARCHAR(50) NOT NULL,
    size VARCHAR(10) NOT NULL,
    price DECIMAL(5, 2) NOT NULL,
    PRIMARY KEY (pizza_id)
);

CREATE TABLE orders (
    order_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_time VARCHAR(20) NOT NULL,
    custid INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    PRIMARY KEY (order_id)
);

CREATE TABLE order_details (
    order_details_id INT NOT NULL,
    order_id INT NOT NULL,
    pizza_id VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_details_id)
);




-- 2. Add all Foreign Keys
ALTER TABLE pizzas
ADD CONSTRAINT fk_pizzas_pizza_type
FOREIGN KEY (pizza_type_id) REFERENCES pizza_types (pizza_type_id);

ALTER TABLE orders
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY (custid) REFERENCES customers (custid);

ALTER TABLE order_details
ADD CONSTRAINT fk_order_details_order
FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_details
ADD CONSTRAINT fk_order_details_pizza
FOREIGN KEY (pizza_id) REFERENCES pizzas (pizza_id);