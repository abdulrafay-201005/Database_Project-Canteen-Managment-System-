USE canteen_db;
SELECT * FROM customers;
SELECT * FROM items;
SELECT * FROM orders;
SELECT * FROM order_details;
SELECT * FROM payments;

INSERT INTO customers (name, phone) VALUES
('Ali', '03001234567'),
('Ahmed', '03001111111'),
('Sara', '03002222222'),
('Fatima', '03003333333'),
('Zain', '03005555555'),
('Mubeen', '03006666666'),
('Abdul', '03007777777'),
('Rafay', '03008888888'),
('Ayesha', '03009999999');

INSERT INTO items (name, price, category) VALUES
('Burger', 250, 'Fast Food'),
('Tea', 80, 'Drinks'),
('Pizza', 500, 'Fast Food'),
('Sandwich', 150, 'Fast Food'),
('Coffee', 120, 'Drinks'),
('Juice', 100, 'Drinks'),
('Beef Burger', 300, 'Fast Food'),
('Water', 50, 'Drinks'),
('BBQ Roll', 200, 'BBQ'),
('Fried Chicken', 350, 'Fast Food'),
('Pinacolada', 180, 'Drinks'),
('Latte', 150, 'Drinks');

INSERT INTO orders (customer_id, total_amount) VALUES
(1, 330),
(2, 500),
(3, 270),
(4, 220),
(5, 350);

INSERT INTO order_details (order_id, item_id, quantity, price) VALUES
(1, 1, 1, 250),
(1, 2, 1, 80),

(2, 3, 1, 500),

(3, 4, 1, 150),
(3, 5, 1, 120),

(4, 5, 1, 120),
(4, 6, 1, 100),

(5, 7, 1, 300),
(5, 8, 1, 50);

INSERT INTO payments (order_id, amount, payment_method) VALUES
(1, 330, 'Cash'),
(2, 500, 'Card'),
(3, 270, 'Cash'),
(4, 220, 'Cash'),
(5, 350, 'Card');

_SELECT name FROM customers
WHERE customer_id IN (
SELECT customer_id FROM orders WHERE total_amount > 1000
);


-- All the 3 queries in the worksheet 
--1
INSERT INTO customers (name, phone)
VALUES ('Ali', '03001234567');

INSERT INTO items (name, price, category)
VALUES
('Burger', 250, 'Fast Food'),
('Tea', 80, 'Drinks');

--2
SELECT category, COUNT(*) FROM items GROUP BY category;


--3
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;