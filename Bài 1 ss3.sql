-- trong phần update người nhân viên đã update toàn bộ các mặt hàng siêu thị giảm 10% nên đã gây ra thất thoát
-- Ở cuối câu lệnh update đã quên điều kiện để cập nhật sản phẩm
create database baitap;
use baitap;
CREATE TABLE PRODUCTS (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100) not null,
Category VARCHAR(50) not null,
OriginalPrice DECIMAL(18, 2) check(OriginalPrice>=0)
);
INSERT INTO PRODUCTS (ProductID, ProductName, Category,
OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
where Category = 'Electronics';
