-- Bảng ORDERS cần lưu: Mã đơn, Ngày đặt, Tổng tiền, và Mã khách hàng.
-- Nếu không ai nhập "Ngày đặt", hệ thống phải tự động lấy ngày hiện tại làm mặc định.
-- Bẫy dữ liệu (Edge Case): Nếu bạn tạo bảng ORDERS trước khi tạo bảng CUSTOMERS, hệ thống sẽ báo lỗi khóa ngoại.
-- Yêu cầu:

-- Phân tích (I/O): Xác định các cột, kiểu dữ liệu tương ứng và các Ràng buộc (Constraints) cần thiết cho bảng.
-- Thiết kế & Triển khai:
-- Viết script SQL hoàn chỉnh (CREATE TABLE) để tạo bảng.
-- Đảm bảo tính toàn vẹn dữ liệu.
-- Sắp xếp thứ tự chạy các câu lệnh sao cho không bị lỗi.

CREATE TABLE customers(
	customers_id INT AUTO_INCREMENT PRIMARY KEY,
	customers_name VARCHAR(100) NOT NULL
);
CREATE TABLE orders(
	orders_id INT AUTO_INCREMENT PRIMARY KEY,
	orders_date DATETIME DEFAULT(CURRENT_DATE),
    orders_total DECIMAL(10,2) NOT NULL,
    customers_id INT,
    FOREIGN KEY (customers_id) REFERENCES customers(customers_id)
)