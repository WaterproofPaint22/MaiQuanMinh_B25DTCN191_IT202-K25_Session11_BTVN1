DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_current_status VARCHAR(20);

    SELECT status INTO v_current_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    IF v_current_status = 'Pending' THEN
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
        
        SELECT 'Hủy lịch khám thành công' AS Status_Message;
    ELSE
        SELECT 'Không thể hủy. Lịch khám này đã hoàn tất hoặc đã bị hủy từ trước đó.' AS Status_Message;
    END IF;
    
END //

DELIMITER ;