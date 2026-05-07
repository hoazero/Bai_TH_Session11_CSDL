CREATE DATABASE RikkeiClinicDB2;
USE RikkeiClinicDB2;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa

-- Phần A: Phân tích & Thiết kế 
/* Phân tích I/O: Liệt kê các dữ liệu Đầu vào. Để trả về "Thông báo trạng thái" cho hệ thống, 
bạn sẽ sử dụng loại tham số nào (IN, OUT, hay INOUT)? Vì sao? 
Input của Procedure ProcessPrescription
Tham số	               Kiểu	       Ý nghĩa
p_patient_id	       INT	       Mã bệnh nhân
p_medicine_id	       INT	       Mã thuốc
p_quantity	           INT	       Số lượng thuốc kê
p_discount_code	       VARCHAR	   Mã giảm giá

Output trả về trạng thái : OUT p_message VARCHAR(255) vì cần trả về trạng thái cuối cùng cho Backend.
Backend chỉ cần đọc: Thành công hay thất bại
Không cần truyền dữ liệu vào từ phía ngoài.
=> OUT phù hợp nhất để xuất thông báo xử lý.
*/

/*  Thiết kế luồng: Vẽ sơ đồ hoặc gạch đầu dòng các bước xử lý logic.
 Nêu rõ đoạn nào bạn sẽ sử dụng biến cục bộ (Local Variables) để lưu trữ 
 dữ liệu tạm thời (như đơn giá thuốc, 
số tiền sau khi tính toán) trước khi cập nhật vào bảng.
- Nhận dữ liệu đầu vào: Mã bệnh nhân, mã thuốc, số lượng thuốc, mã giảm giá
- Lấy thông tin thuốc: Đơn giá thuốc, số lượng tồn kho hiện tại
- Kiểm tra tồn kho: Nếu số lượng yêu cầu lớn hơn tồn kho: Dừng giao dịch, không trừ kho, không tính tiền
- Trả về: "Thất bại: Kho không đủ thuốc"
- Nếu tồn kho đủ: Tính thành tiền:
Thành tiền = Số lượng × Đơn giá, kiểm tra mã giảm giá:, nếu mã = 'NV-RIKKEI', giảm 50% tổng tiền
- Nếu mã sai hoặc NULL: Giữ nguyên giá gốc
- Cập nhật kho: Trừ số lượng thuốc đã kê, cập nhật công nợ: Cộng số tiền cuối cùng vào total_due
- Trả về thông báo: "Thành công: Đã xử lý đơn thuốc"
*/

-- Phần B: Triển khai Code & Kiểm thử 
-- Khởi tạo nhanh 2 bảng mẫu 
CREATE TABLE Medicine (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(18,2),
    stock INT
);

CREATE TABLE Patient_Invoice (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2)
);

INSERT INTO Medicine 
VALUES	(1, 'Amoxicillin 500mg', 15000, 100),
		(2, 'Panadol Extra', 5000, 5);

INSERT INTO Patient_Invoice 
VALUES	(1, 0),
		(2, 0),
		(3, 0);
 
-- Viết mã SQL khởi tạo Procedure ProcessPrescription bám sát luồng thiết kế.
DELIMITER $$

CREATE PROCEDURE ProcessPrescription(
    IN p_patient_id INT,          
    IN p_medicine_id INT,        
    IN p_quantity INT,         
    IN p_discount_code VARCHAR(50),
    OUT p_message VARCHAR(255)   
)

BEGIN
    -- Khai báo biến tạm
    DECLARE v_price DECIMAL(18,2);      
    DECLARE v_stock INT;              
    DECLARE v_total DECIMAL(18,2);      
    DECLARE v_final DECIMAL(18,2); 

    -- Lấy giá thuốc và số lượng tồn kho
    SELECT price, stock
    INTO v_price, v_stock
    FROM Medicines
    WHERE medicine_id = p_medicine_id;

    -- Kiểm tra kho có đủ thuốc không
    IF p_quantity > v_stock THEN
        -- Không đủ thuốc
        SET p_message = 'Thất bại: Kho không đủ thuốc';
    ELSE
        -- Tính tiền gốc
        SET v_total = p_quantity * v_price;

        -- Kiểm tra mã giảm giá
        IF p_discount_code = 'NV-RIKKEI' THEN

            -- Giảm 50%
            SET v_final = v_total * 0.5;
        ELSE
            -- Không giảm giá
            SET v_final = v_total;
        END IF;

        -- Trừ số lượng thuốc trong kho
        UPDATE Medicines
        SET stock = stock - p_quantity
        WHERE medicine_id = p_medicine_id;

        -- Cộng tiền vào công nợ bệnh nhân
        UPDATE Patient_Invoices
        SET total_due = total_due + v_final
        WHERE patient_id = p_patient_id;

        -- Báo thành công
        SET p_message = 'Thành công: Đã xử lý đơn thuốc';
    END IF;
END $$

DELIMITER ;

-- Viết 3 câu lệnh CALL để chứng minh hệ thống xử lý thành công 3 kịch bản: 
-- (1) Kê đơn bình thường không có mã giảm giá; (2) Kê đơn có mã NV-RIKKEI; 
-- (3) Kê đơn vượt quá số lượng tồn kho (Bẫy 1).
CALL ProcessPrescription( 1, 1, 2, NULL,
    @msg
);

SELECT @msg;

CALL ProcessPrescription( 2, 1, 4, 'NV-RIKKEI',
    @msg
);

SELECT @msg;

CALL ProcessPrescription( 3, 2, 10, NULL,
    @msg
);

SELECT @msg;