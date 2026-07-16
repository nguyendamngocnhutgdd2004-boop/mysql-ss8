USE quan_ly_ban_hang;

-- Xóa procedure cũ nếu đã tồn tại để tránh lỗi trùng lặp
DROP PROCEDURE IF EXISTS sp_check_employee_income;

DELIMITER //

CREATE PROCEDURE sp_check_employee_income(
    IN ten_nhan_vien VARCHAR(100),
    IN muc_luong DECIMAL(15,2)
)
BEGIN
    -- Khai báo biến để lưu chuỗi mô tả mức thu nhập
    DECLARE muc_thu_nhap VARCHAR(50);

    -- Kiểm tra các điều kiện rẽ nhánh bằng IF - ELSEIF - ELSE
    IF muc_luong >= 15000000 THEN
        SET muc_thu_nhap = 'Thu nhập cao';
    ELSEIF muc_luong >= 8000000 AND muc_luong < 15000000 THEN
        SET muc_thu_nhap = 'Thu nhập trung bình';
    ELSE
        SET muc_thu_nhap = 'Thu nhập thấp';
    END IF;

    -- Hiển thị kết quả ra màn hình (Gồm tên và mức thu nhập)
    SELECT ten_nhan_vien AS HoTen, muc_thu_nhap AS MucThuNhap;
END //

DELIMITER ;
