CREATE TABLE Products
(
    product_id     SERIAL PRIMARY KEY,
    category_id    INT,
    price          NUMERIC(12, 2),
    stock_quantity INT
);

INSERT INTO Products (category_id, price, stock_quantity)
VALUES (1, 150000.00, 100),  -- ESP32 Dev Board
       (1, 45000.00, 250),   -- DHT11 Sensor
       (1, 120000.00, 80),   -- LCD I2C Display
       (2, 25000000.00, 15), -- Laptop Gaming
       (2, 8500000.00, 30),  -- Monitor 27 inch
       (2, 1200000.00, 50),  -- Smart Gateway
       (3, 1500000.00, 120), -- Mechanical Keyboard
       (3, 450000.00, 200),  -- Mouse Logitech
       (3, 250000.00, 500),  -- USB Cable C
       (1, 35000.00, 1000);

INSERT INTO Products (category_id, price, stock_quantity)
SELECT floor(random() * 50 + 1)::INT,        -- 50 loại danh mục khác nhau
       (random() * 1000000 + 1000)::NUMERIC, -- Giá từ 1k đến 1 triệu
       floor(random() * 1000)::INT           -- Tồn kho từ 0 đến 1000
FROM generate_series(1, 1000000);


ANALYZE Products;

CREATE INDEX idx_category_id ON Products (category_id);
CLUSTER Products USING idx_category_id;

CREATE INDEX idx_price ON Products (price);

EXPLAIN ANALYZE
SELECT *
FROM Products
WHERE category_id = 1
ORDER BY price;