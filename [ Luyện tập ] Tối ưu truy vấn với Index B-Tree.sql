CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY ,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

CREATE INDEX idx_orders_customer ON orders(customer_id);

SELECT * FROM orders
WHERE customer_id = 1;