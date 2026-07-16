DELIMITER //

CREATE PROCEDURE sp_get_avg_salary()
BEGIN
    -- 1. Khai báo biến để lưu lương trung bình
    DECLARE avg_sal DECIMAL(10, 2);
    
    -- 2. Tính toán và gán giá trị vào biến bằng INTO
    SELECT AVG(salary) INTO avg_sal FROM employees;
    
    -- 3. Hiển thị giá trị của biến ra màn hình
    SELECT avg_sal AS average_salary;
END //

DELIMITER ;
