EXPLAIN ANALYZE  select *
FROM orders o
WHERE o.customer_id = 1;

CREATE INDEX idx_orders_customer_id ON orders( customer_id);