CREATE DATABASE Auto_Tagging;
USE Auto_Tagging;

CREATE TABLE Users (
  user_id      INT PRIMARY KEY,
  full_name    VARCHAR(100),
  total_orders INT
);

-- Dữ liệu mẫu
INSERT INTO Users VALUES
  (1, 'Nguyen Van A', 650),   -- Kim Cương
  (2, 'Tran Thi B',   300),   -- Vàng
  (3, 'Le Van C',     50),    -- Bạc
  (4, 'Pham Thi D',   100),   -- Vàng (đúng biên)
  (5, 'Hoang Van E',  500),   -- Vàng (đúng biên)
  (6, 'Do Thi F',     NULL);  -- Mới đăng ký

SELECT full_name,
  CASE
    WHEN total_orders IS NULL THEN 'Chưa xếp hạng'
    WHEN total_orders > 500   THEN 'Kim Cương'
    WHEN total_orders >= 100  THEN 'Vàng'
    ELSE                           'Bạc'
  END AS Xep_Hang
FROM Users
ORDER BY 
	total_orders IS NULL ASC,  
	total_orders DESC;