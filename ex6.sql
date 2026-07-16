USE quan_ly_ban_hang;

-- Xóa procedure cũ nếu đã tồn tại để tránh lỗi trùng lặp
DROP PROCEDURE IF EXISTS sp_classify_student;

DELIMITER //

CREATE PROCEDURE sp_classify_student(
    IN diem_trung_binh DECIMAL(3,1),
    OUT xep_loai VARCHAR(50)
)
BEGIN
    -- Khai báo biến trung gian để lưu kết quả phân loại
    DECLARE bien_trung_gian VARCHAR(50);

    -- Sử dụng cấu trúc CASE dạng điều kiện (Searched CASE)
    CASE 
        WHEN diem_trung_binh >= 8.0 THEN 
            SET bien_trung_gian = 'Giỏi';
        WHEN diem_trung_binh >= 6.5 AND diem_trung_binh < 8.0 THEN 
            SET bien_trung_gian = 'Khá';
        WHEN diem_trung_binh >= 5.0 AND diem_trung_binh < 6.5 THEN 
            SET bien_trung_gian = 'Trung bình';
        ELSE 
            SET bien_trung_gian = 'Yếu';
    END CASE;

    -- Gán kết quả từ biến trung gian vào tham số OUT để trả ra ngoài
    SET xep_loai = bien_trung_gian;
END //

DELIMITER ;
