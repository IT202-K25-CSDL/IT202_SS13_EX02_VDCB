USE RikkeiClinicDB;

UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104; 

DROP TRIGGER IF EXISTS PreventStatusRevert; 
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không thể chỉnh sửa hoặc thay đổi trạng thái của lịch khám đã hoàn thành!';
    END IF;
END //

DELIMITER ; 

/*
Khi chạy lệnh này, NEW.status sẽ có giá trị là 'Completed'. 
Trigger cũ kiểm tra điều kiện IF NEW.status = 'Completed', điều kiện này ĐÚNG, 
lập tức kích hoạt SIGNAL SQLSTATE '45000' và ném ra lỗi. Kết quả là bạn không thể chuyển một 
lịch khám sang trạng thái 'Completed', dù đây là thao tác hoàn toàn hợp lệ.
*/