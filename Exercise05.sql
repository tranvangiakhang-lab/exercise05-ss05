CREATE DATABASE IF NOT EXISTS MarketingTool;
USE MarketingTool;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (full_name, total_orders) VALUES
('Nguyễn Văn Kim Cương', 600),
('Trần Thị Vàng', 250),
('Lê Văn Bạc', 50),
('Phạm Mới Đăng Ký', NULL),
('Hoàng 100 Đơn', 100);

SELECT 
    full_name AS Tên_Khách_Hàng,
    CASE 
        WHEN total_orders IS NULL THEN 'Bạc (Mới)'

        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng' 

        ELSE 'Bạc' 
    END AS Xep_Hang
FROM Users;