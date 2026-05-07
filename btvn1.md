Câu lệnh tái hiện lỗi hệ thống: CALL CancelAppointment(105);

Lỗi: lịch khám có ID 105 đã ở trạng thái 'Completed' nhưng nếu chạy lệnh trên, hệ thống vẫn sẽ cho phép hủy lịch này.

Giải thích lỗi: Stored Procedure cũ thực thi lệnh UPDATE chỉ dựa vào appointment_id vì đoạn code không có điều kiện IF để kiểm tra trạng thái hiện tại và không có điều kiện AND status = 'Pending' trong mệnh đề WHERE, dẫn đến việc nó ghi đè lên mọi trạng thái bất chấp quy tắc nghiệp vụ.