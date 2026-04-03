CREATE TABLE Customers
(
    customer_id SERIAL PRIMARY KEY,
    name        VARCHAR(100)        NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Orders
(
    order_id    SERIAL PRIMARY KEY,
    customer_id INT,
    amount      NUMERIC(15, 2) CHECK (amount >= 0),
    order_date  DATE DEFAULT CURRENT_DATE,

    -- Đây chính là dòng "kiểm tra" thần thánh:
    CONSTRAINT fk_customer_existence
        FOREIGN KEY (customer_id)
            REFERENCES Customers (customer_id)
);

-- Nạp 5 khách hàng mẫu
INSERT INTO Customers (name, email)
VALUES ('Chuong Pham', 'chuong.pham@architect.com'),
       ('Nguyen Van A', 'vana@gmail.com'),
       ('Tran Thi B', 'thib@yahoo.com'),
       ('Le Van C', 'vanc@outlook.com'),
       ('Hoang Thi D', 'thid@tech.vn');

-- Nạp 5 đơn hàng cho các khách hàng trên (ID từ 1 đến 5)
INSERT INTO Orders (customer_id, amount, order_date)
VALUES (1, 1500000, '2026-04-01'),
       (2, 450000, '2026-04-02'),
       (1, 800000, '2026-04-02'),
       (3, 2100000, '2026-04-03'),
       (5, 120000, '2026-04-03');

--
CREATE PROCEDURE add_order(in p_customer_id int, in p_amount numeric)
    LANGUAGE plpgsql
AS
$$
BEGIN
    PERFORM 1 customer_id FROM Customers WHERE customer_id = p_customer_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Customer with ID % does not exist', p_customer_id;
    end if;

    INSERT INTO Orders(customer_id, amount, order_date)
    VALUES (p_customer_id, p_amount, CURRENT_DATE);

    RAISE NOTICE 'Order added successfully for customer ID %', p_customer_id;
end;
$$;

CALL add_order(1, 100000);