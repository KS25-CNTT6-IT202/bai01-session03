-- 1. Tạo bảng sản phẩm (Đảm bảo cấu trúc chuẩn)
CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    OriginalPrice DECIMAL(18, 2) NOT NULL
);

-- 2. Chèn dữ liệu mẫu
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. THỰC THI CẬP NHẬT GIÁ (Đã sửa lỗi gây hỏng dữ liệu)
-- Bước A: Tạm thời tắt Safe Update Mode để có thể cập nhật theo Category
SET SQL_SAFE_UPDATES = 0;

-- Bước B: Cập nhật giảm giá 10% chỉ dành riêng cho danh mục 'Electronics'
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

-- Bước C: Bật lại Safe Update Mode để đảm bảo an toàn hệ thống
SET SQL_SAFE_UPDATES = 1;

-- 4. Truy vấn đối soát kết quả
SELECT * FROM PRODUCTS;