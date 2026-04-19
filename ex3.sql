create database BTVN_SS3;
use BTVN_SS3;

-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY IDENTITY(1,1),
	FullName VARCHAR(100),
	Email VARCHAR(100),
	City VARCHAR(50),
	LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
	Status VARCHAR(20),
	Gender VARCHAR(10),
	Date0fBirth DATE,
	Points INT,
	Address VARCHAR(255)
);

-- Trạng thai tai khoan (Active, Locked. .. )

-- 2. Dữ liệu mau với cac "Bay dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyen Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active' ), -- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ), -- Mới mua (loại )
(N'Le Van C', NULL, N'Ha Noi', '2025-01-15', 'Active' ), -- Loi: Không co Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ), -- Lôi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' ); -- Lôi: Sai thanh pho

-- Input (Đầu vào): * Bảng dữ liệu: CUSTOMERS (Hàng triệu dòng, hàng chục cột).
-- Các cột cần quét để lọc: City, LastPurchaseDate, Email, Status.
-- Output (Đầu ra): * Chỉ gồm 2 cột: FullName và Email.

-- SELECT * là sai lầm làm "nghẽn cổ chai" vì:
-- Lãng phí tài nguyên: Bảng có hàng chục cột (Địa chỉ, Ngày sinh, Giới tính, Điểm thưởng...). Nếu dùng *, máy chủ phải đọc và truyền tải hàng triệu dữ liệu thừa qua mạng, trong khi Marketing chỉ cần Tên và Email.
-- Chi phí bộ nhớ: Hệ thống gửi mail tự động sẽ phải nạp toàn bộ các cột thừa này vào RAM, dễ dẫn đến tình trạng treo máy (Crash) nếu danh sách khách hàng quá lớn.
-- Tốc độ: Truy vấn cụ thể tên cột giúp Database tận dụng Index tốt hơn, tăng tốc độ phản hồi từ vài phút xuống còn vài giây.

-- Thiết kế giải pháp (Logic lọc dữ liệu)
-- Để đáp ứng nghiệp vụ và tránh "Bẫy dữ liệu", chúng ta cần áp dụng 4 tầng lọc:
-- Vị trí địa lý: City = N'Hà Nội' (Dùng tiền tố N cho dữ liệu tiếng Việt có dấu).
-- Thời gian mua hàng: LastPurchaseDate < '2025-10-01' (Tính từ 01/04/2026 lùi lại 6 tháng).
-- Lọc giá trị rác: Email IS NOT NULL (Loại bỏ những người không có email để tránh lỗi hệ thống gửi thư).
-- Tình trạng tài khoản: Status = 'Active' (Chỉ gửi cho người dùng đang hoạt động, loại bỏ những người bị Locked).

-- Viết lại
SELECT 
    FullName, 
    Email
FROM CUSTOMERS
WHERE 	City = N'Hà Nội'
		AND LastPurchaseDate < '2025-10-01'
		AND Email IS NOT NULL
		AND Status = 'Active';