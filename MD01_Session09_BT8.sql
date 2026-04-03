-- Tạo bảng khách hàng trước
CREATE TABLE Customers
(
    customer_id SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    total_spent NUMERIC(15, 2) DEFAULT 0
);

-- Tạo bảng đơn hàng sau
CREATE TABLE Orders
(
    order_id     SERIAL PRIMARY KEY,
    customer_id  INT,
    total_amount NUMERIC(15, 2) NOT NULL,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES Customers (customer_id)
);

-- Nạp khách hàng
INSERT INTO Customers (name, total_spent)
VALUES ('Chuong Pham', 0),        -- Chưa mua gì
       ('Nguyen Van A', 1500000), -- Đã mua 1 đơn 1tr5
       ('Tran Thi B', 2500000),   -- Đã mua 2 đơn tổng 2tr5
       ('Le Van C', 0),
       ('Hoang Thi D', 500000);

-- Nạp đơn hàng tương ứng
INSERT INTO Orders (customer_id, total_amount)
VALUES (2, 1500000), -- Của Nguyen Van A
       (3, 1000000), -- Của Tran Thi B (đơn 1)
       (3, 1500000), -- Của Tran Thi B (đơn 2)
       (5, 500000);
-- Của Hoang Thi D

-- Cập nhật thống kê
ANALYZE Customers;
ANALYZE Orders;

--
CREATE PROCEDURE add_order_and_update_customer(in p_customer_id int, in p_amount numeric)
    LANGUAGE plpgsql
AS
$$
declare
BEGIN
    -- Kiểm tra xem khách hàng có tồn tại không
    PERFORM 1 customer_id FROM Customers WHERE customer_id = p_customer_id;
    if not found then
        raise exception 'Customer with ID % does not exist', p_customer_id;
    end if;

    INSERT INTO Orders(customer_id, total_amount)
    VALUES (p_customer_id, p_amount);

    UPDATE Customers
    SET total_spent = total_spent + p_amount
    WHERE customer_id = p_customer_id;

    RAISE NOTICE 'Da them don hang: % va cap nhat chi tieu cho khach: %', p_amount, p_customer_id;

end;
$$;

drop procedure add_order_and_update_customer;

CALL add_order_and_update_customer(2, 1500000);
