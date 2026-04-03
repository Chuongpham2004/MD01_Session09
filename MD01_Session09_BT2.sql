INSERT INTO users (username, email, password_hash, created_at)
SELECT 'user_' || i,
       'user_' || i || '@techmaster.edu.vn',
       md5(random()::text),                     -- Giả lập password đã hash
       now() - (random() * interval '365 days') -- Ngày tạo ngẫu nhiên trong 1 năm qua
FROM generate_series(1, 10000) s(i);

-- Nhớ ANALYZE để Postgres cập nhật thống kê dữ liệu
ANALYZE users;

CREATE INDEX idx_users_email ON users USING HASH (email);

EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'user_1@techmaster.edu.vn';