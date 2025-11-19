CREATE DATABASE store;
USE store;
CREATE TABLE countries (

    code INT PRIMARY KEY ,
    name VARCHAR(20),
    continent_name VARCHAR(20)

);
CREATE TABLE users(
    id INT PRIMARY KEY ,
    full_name VARCHAR(20),
    email VARCHAR(20),
    gender CHAR(1),
    date_of_birth VARCHAR(15),
    created_at DATETIME,
    country_code INT,
    FOREIGN KEY (country_code) REFERENCES countries(code)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(10),
    price INT,
    status VARCHAR(10),
    created_at DATETIME
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    user_id INT,
    status VARCHAR(6),
    created_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE order_products (
    order_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


SHOW TABLES;


ALTER TABLE countries
    ADD CONSTRAINT unique_country_name UNIQUE (name);

ALTER TABLE countries
    MODIFY continent_name VARCHAR(20) NOT NULL;

ALTER TABLE users
ADD CONSTRAINT unique_user_email UNIQUE (email);

ALTER TABLE users
ADD CONSTRAINT check_user_gender CHECK ( gender IN ('m','f'));

ALTER TABLE orders
ADD CONSTRAINT check_order_status
check ( status IN ('start' , 'finish'));

ALTER TABLE order_products
MODIFY quantity INT DEFAULT 0;

ALTER TABLE products
MODIFY price INT DEFAULT 0;

ALTER TABLE products
MODIFY name VARCHAR(10) NOT NULL ;

ALTER TABLE products
ADD CONSTRAINT check_product_status
CHECK ( status IN ('valid' , 'expired'));




ALTER TABLE users
MODIFY created_at DATETIME DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE products
MODIFY created_at DATETIME DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE orders
MODIFY created_at DATETIME DEFAULT CURRENT_TIMESTAMP;

INSERT INTO countries (code, name, continent_name)
VALUES (1, 'Saudi' , 'Asia');

INSERT INTO users (id, full_name, email, gender, date_of_birth, created_at, country_code)
VALUES (1, 'Saud Alanazi', 'saud@example.com', 'm', '1999-10-10', NOW(), 1);

INSERT INTO orders (id, user_id, status, created_at)
VALUES (1, 1, 'start', NOW());

INSERT INTO products (id, name, price, status, created_at)
VALUES (1, 'Laptop', 3500, 'valid', NOW());

INSERT INTO order_products (order_id, product_id, quantity)
VALUES (1, 1, 3);


UPDATE countries
SET continent_name = 'Middle East' WHERE code = 1;



DELETE FROM order_products WHERE product_id = 1;

DELETE FROM products WHERE id = 1;



SELECT * FROM countries;
SELECT * FROM users;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_products;



