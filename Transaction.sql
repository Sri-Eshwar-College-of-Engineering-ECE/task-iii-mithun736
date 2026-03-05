CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price NUMERIC(10,2),
    stock INT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20)
);


CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    price NUMERIC(10,2)
);


CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_method VARCHAR(50),
    amount NUMERIC(10,2),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers(name,email,phone)
VALUES
('Rahul','rahul@gmail.com','9876543210'),
('Anita','anita@gmail.com','9876543211');

INSERT INTO products(product_name,price,stock)
VALUES
('Laptop',50000,10),
('Mouse',500,100);


CREATE INDEX idx_customer_email
ON customers(email);

CREATE INDEX idx_order_customer
ON orders(customer_id);

SELECT c.name, o.order_id, o.order_date
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.email = 'rahul@gmail.com';


BEGIN;

INSERT INTO orders(customer_id,status)
VALUES(1,'Placed');

INSERT INTO payments(order_id,payment_method,amount)
VALUES(1,'UPI',50000);

COMMIT;

ROLLBACK;

EXPLAIN SELECT * FROM orders WHERE customer_id = 1;