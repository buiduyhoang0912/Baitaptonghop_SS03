CREATE DATABASE shop_thoi_trang;
USE shop_thoi_trang;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name NVARCHAR(100) NOT NULL,
    size VARCHAR(5) NULL,
    price DECIMAL(18, 2)
);

INSERT INTO products (product_id, product_name, size, price) VALUES
('P01', N'Áo sơ mi trắng', 'L', 250000),
('P02', N'Quần Jean xanh', 'M', 450000),
('P03', N'Áo thun Basic', 'XL', 150000),
('P04', N'Áo hoodie', NULL, 200000);

UPDATE products
SET price = 400000
WHERE product_id = 'P02';

SET SQL_SAFE_UPDATES = 0;

UPDATE products
SET price = price * 1.1;

SELECT * FROM products;