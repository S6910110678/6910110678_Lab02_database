--  ขั้นตอนที่ 2 ออกแบบและสร้างตารางจากโจทย์ลูกค้า
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    category_id INTEGER NOT NULL REFERENCES categories(id)
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE orders (
    id  SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);

-- ขั้นตอนที่ 3 ฝึกเขียนคำสั่ง SQL (CRUD & JOIN)
INSERT INTO categories (name) VALUES
  ('Computers'),
  ('Accessories'),
  ('Displays');

INSERT INTO products (name, price, stock, is_active, category_id) VALUES
  ('Laptop', 1000.00, 10, TRUE, 1),
  ('Tablet', 300.00, 15, FALSE, 1),
  ('Keyboard', 50.00, 25, TRUE, 2),
  ('Mouse', 30.00, 40, FALSE, 2),
  ('Monitor', 200.00, 12, TRUE, 3),
  ('Printer', 150.00, 8, FALSE, 3);

INSERT INTO customers (name, email) VALUES
  ('Apart Bondee', 'apart@example.com'),
  ('Conan Daibun', 'conan@example.com'),
  ('Ethan Faiyen','ethan@example.com');

INSERT INTO orders (customer_id) VALUES
  (1),
  (2);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
  (1, 3, 3, 150.00),
  (1, 4, 3, 120.00),
  (2, 5, 1, 200.00),
  (2, 6, 1, 150.00);

UPDATE products
SET price = 950.00
WHERE id = 1;

SELECT id, name, price FROM products WHERE id = 1;

--DELETE FROM categories WHERE id = 1;

SELECT
  p.name AS product_name,
  p.price,
  c.name AS category_name
FROM products AS p
INNER JOIN categories AS c ON p.category_id = c.id
ORDER BY p.price DESC;

SELECT
  o.id AS order_id,
  cu.name AS customer_name,
  o.created_at,
  SUM(oi.quantity * oi.unit_price) AS total_amount
FROM orders AS o
INNER JOIN customers AS cu ON o.customer_id = cu.id
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY o.id, cu.name, o.created_at
ORDER BY o.id;

SELECT
  c.id AS category_id,
  c.name AS category_name,
  COUNT(p.id) AS product_count
FROM categories AS c
LEFT JOIN products AS p ON c.id = p.category_id
GROUP BY c.id, c.name
ORDER BY c.id;

INSERT INTO categories (name) VALUES ('Networking');