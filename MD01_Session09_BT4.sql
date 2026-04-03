CREATE TABLE Sales
(
    sale_id     SERIAL PRIMARY KEY,
    customer_id INT,
    product_id  INT,
    sale_date   DATE,
    amount      NUMERIC(15, 2)
);

INSERT INTO Sales (customer_id, product_id, sale_date, amount)
SELECT
    floor(random() * 5000 + 1)::INT,       -- Ngẫu nhiên 5000 khách hàng
    floor(random() * 500 + 1)::INT,        -- Ngẫu nhiên 500 sản phẩm
    CURRENT_DATE - (random() * 365)::INT,  -- Ngày ngẫu nhiên trong 1 năm qua
    (random() * 5000000 + 10000)::NUMERIC  -- Số tiền từ 10k đến 5tr
FROM generate_series(1, 100000);

-- Cập nhật thống kê dữ liệu
ANALYZE Sales;

CREATE VIEW v_customer_sales AS
    SELECT s.customer_id, sum(s.amount) as CustomerSales FROM Sales s GROUP BY customer_id;

SELECT * FROM v_customer_sales WHERE CustomerSales > 100000 ORDER BY CustomerSales DESC;

UPDATE v_customer_sales SET CustomerSales = 100000 WHERE customer_id = 1;
