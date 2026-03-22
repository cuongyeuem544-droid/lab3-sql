-- ================================
-- LAB 3 - AN BINH MART
-- ================================

-- 1. Tạo bảng customers
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    phone_number VARCHAR(20)
);

-- 2. Tạo bảng products
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price NUMERIC(10,2)
);

-- ================================
-- 3. Thêm dữ liệu customers
-- ================================
INSERT INTO customers (full_name, phone_number) VALUES
('Nguyễn Văn An', '0901'),
('Trần Văn Bình', '0902'),
('Lê Thị Mai', '0903'),
('Phạm Văn Cường', '0904'),
('Đỗ Văn Hùng', '0905'),
('Võ Thị Lan', '0906'),
('Bùi Văn Nam', '0907'),
('Ngô Thu Trang', '0908'),
('Đặng Văn Phúc', '0909'),
('Hoàng Minh Đức', '0910');

-- ================================
-- 4. Thêm dữ liệu products
-- ================================
INSERT INTO products (product_name, price) VALUES
('Mì tôm', 3500),
('Sữa', 32000),
('Nước suối', 6000),
('Bánh', 12000),
('Đường', 28000),
('Muối', 7000),
('Nước mắm', 18000),
('Dầu ăn', 45000),
('Gạo', 140000),
('Trứng', 30000),
('Coca', 10000),
('Pepsi', 10000),
('Xà phòng', 15000),
('Kem đánh răng', 22000),
('Bột giặt', 125000),
('Khăn giấy', 18000),
('Cà phê', 45000),
('Chocopie', 35000),
('Sữa chua', 8000),
('Nước rửa chén', 39000);

-- ================================
-- 5. Bài 1
-- ================================
SELECT 
    product_name AS TenSanPham,
    price AS DonGia
FROM products;

-- ================================
-- 6. Bài 2
-- ================================
SELECT 
    full_name,
    phone_number
FROM customers
WHERE full_name LIKE '%Văn%';

-- ================================
-- 7. Bài 3
-- ================================
SELECT 
    product_name,
    price
FROM products
ORDER BY price DESC;

-- ================================
-- 8. Bài 4
-- ================================
SELECT 
    product_name,
    price
FROM products
ORDER BY price ASC
LIMIT 3;