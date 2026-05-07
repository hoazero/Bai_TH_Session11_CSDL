USE RikkeiClinicDB;

-- Phần A: Phân tích & Đề xuất đa giải pháp 
/* Định nghĩa I/O: Xác định rõ số lượng và loại tham số (IN, OUT, INOUT) cần dùng.
Tham số đầu vào (IN)
IN p_patient_id INT,
IN p_phone VARCHAR(15)

Tham số đầu ra (OUT)
OUT p_total_due DECIMAL(18,2),
OUT p_message VARCHAR(100)
*/
/* Đề xuất 2 giải pháp: Bằng kiến thức về cấu trúc rẽ nhánh hoặc mệnh đề truy vấn linh hoạt, hãy đề xuất bằng lời ít nhất 2 cách viết logic 
bên trong Procedure để xử lý yêu cầu "tìm theo ID hoặc Phone".
Cách 1 — Dùng cấu trúc rẽ nhánh IF ... ELSEIF
Nếu có patient_id thì tìm theo ID
Nếu không có ID nhưng có phone thì tìm theo Phone
Nếu NULL cả 2 thì báo lỗi

Cách 2 — Dùng truy vấn linh hoạt với OR
Kết hợp kiểm tra NULL trước khi query.
*/
/* So sánh & Lựa chọn: Lập bảng so sánh Ưu/Nhược điểm của 2 cách trên.
Tiêu chí	             Cách 1: IF/ELSEIF	        Cách 2: WHERE OR
Dễ hiểu	                   Cao	                    Trung bình
Dễ debug	               Cao	                    Khó hơn
Linh hoạt	               Trung bình	            Cao
Dễ mở rộng	               Tốt	                    Tốt
Hiệu năng	              Tốt hơn	                Có thể chậm hơn
Phù hợp người mới học	  Rất phù hợp	           Khó hơn

Chọn Cách 1 — IF/ELSEIF vì: Dễ đọc, đúng logic nghiệp vụ, phù hợp kiến thức Stored Procedure cơ bản, dễ kiểm thử và bảo trì
*/

-- Phần B: Thiết kế & Triển khai 
/*  Thiết kế luồng: Gạch đầu dòng tuần tự các bước xử lý của giải pháp đã chọn.
- Bước 1: Kiểm tra NULL cả ID và Phone
- Bước 2: Nếu NULL cả 2 thì trả lỗi
- Bước 3: Nếu có ID thì tìm theo ID
- Bước 4: Nếu có Phone thì tìm theo Phone
- Bước 5: Nếu không tìm thấy thì trả nợ = 0
- Bước 6: Nếu tìm thấy thì trả tổng nợ
- Bước 7: Trả thông báo trạng thái
*/

-- Triển khai Code: Viết Procedure GetPatientDebt hoàn chỉnh.
DELIMITER $$

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_due DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    -- Trường hợp NULL cả 2
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_due = 0;
        SET p_message = 'Lỗi: Vui lòng nhập ID hoặc Số điện thoại';

    -- Tìm theo ID
    ELSEIF p_patient_id IS NOT NULL THEN
        SELECT total_due
        INTO p_total_due
        FROM Patient_Invoices
        WHERE patient_id = p_patient_id;
        IF p_total_due IS NULL THEN
            SET p_total_due = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SET p_message = 'Tra cứu thành công';
        END IF;
        
    -- Tìm theo Phone
    ELSEIF p_phone IS NOT NULL THEN
        SELECT pi.total_due
        INTO p_total_due
        FROM Patient_Invoices pi
        JOIN Patients p
        ON pi.patient_id = p.patient_id
        WHERE p.phone = p_phone;
        IF p_total_due IS NULL THEN
            SET p_total_due = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SET p_message = 'Tra cứu thành công';
        END IF;
    END IF;
END $$
DELIMITER ;

-- Nghiệm thu: Viết 4 lệnh CALL ứng với: (1) Chỉ truyền ID, (2) Chỉ truyền Phone, 
-- (3) Truyền NULL cả 2, (4) Truyền dữ liệu không tồn tại.
CALL GetPatientDebt(
    1,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

CALL GetPatientDebt(
    NULL,
    '0901111222',
    @total_due,
    @message
);

SELECT @total_due, @message;

CALL GetPatientDebt(
    NULL,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

CALL GetPatientDebt(
    999,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;