create database cntt8_ss03;
use cntt8_ss03;
-- Phần phân tích
/*
	- Input cần quét nằm ở bảng Customers
    - Output cần trả ra những cột CustomerName và Email
    - Việc dùng SELECT * với bảng gồm hàng triệu bản ghi sẽ khiến quá trình truy xuất bị chậm và gây nghẽn hệ thống
    - Logic giải pháp lọc dữ liệu: + Lọc thành phố(Hà Nội)
								   + Tài khoản không bị khóa
                                   + Email không được để trống
                                   + Thời gian mua hàng phải từ 6 tháng trở lên
*/
CREATE TABLE customers (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE,
Status VARCHAR(20),
Gender VARCHAR(10),
DateOfBirth DATE,
Points INT,
Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');
select c.FullName, c.Email from customers 
		where City = 'Hà Nội' 
        and Email is not null 
        and LastPurchaseDate < '2025-10-01' 
        and Status = 'Active';