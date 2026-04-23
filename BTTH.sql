
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY , 
    product_name VARCHAR(255) NOT NULL,        -- Tên sản phẩm
    size ENUM('S', 'M', 'L', 'XL', 'XXL'),    -- Size sử dụng ENUM
    price DECIMAL(18, 2) NOT NULL CHECK (price >= 0)
);

INSERT INTO PRODUCTS(product_id, product_name, size, price)
VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, 200000);

-- THAY ĐỔI DỮ LIỆU
SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCTS
SET price = 400000
WHERE product_id = 'P02';

UPDATE products 
SET price = price / 0.9;

-- xóa sp p3
DELETE FROM products
WHERE product_name = 'P03';

-- truy vấn
SELECT product_name, price FROM PRODUCTS 
WHERE price > 300000;



