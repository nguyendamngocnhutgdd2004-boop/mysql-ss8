-- 1. Tạo database giả định nếu chưa tồn tại
CREATE DATABASE IF NOT EXISTS quan_ly_ban_hang;

-- 2. Chỉ định MySQL sử dụng database này
USE quan_ly_ban_hang;

-- 3. Xóa procedure cũ nếu đã tồn tại để tránh lỗi trùng lặp
DROP PROCEDURE IF EXISTS sp_check_order_value;

-- 4. Tạo Stored Procedure
DELIMITER //

CREATE PROCEDURE sp_check_order_value(IN tong_tien DECIMAL(15,2))
BEGIN
    IF tong_tien >= 5000000 THEN
        SELECT 'Đơn hàng giá trị cao' AS ThongBao;
    ELSE
        SELECT 'Đơn hàng bình thường' AS ThongBao;
    END IF;
END //

DELIMITER ;
-- Kiểm tra đơn hàng lớn hơn 5 triệu
CALL sp_check_order_value(6000000);

-- Kiểm tra đơn hàng nhỏ hơn 5 triệu
CALL sp_check_order_value(2500000);
