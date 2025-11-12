-- 🔁 Xóa cơ sở dữ liệu cũ (nếu có) để tạo lại từ đầu
DROP DATABASE IF EXISTS CompanyDB;

-- 1️⃣ Tạo cơ sở dữ liệu mới
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- 2️⃣ Tạo bảng Employees
CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- 3️⃣ Thêm 3 bản ghi nhân viên
INSERT INTO Employees (FirstName, LastName, HireDate, Salary)
VALUES
('John', 'Smith', '2020-03-15', 3500),
('Emily', 'Johnson', '2019-07-10', 4200),
('David', 'Brown', '2022-01-25', 3900);

-- 4️⃣ Cập nhật lương và ngày tuyển dụng theo yêu cầu bài 4
-- Cập nhật lương của nhân viên có EmployeeID = 2 thành 4800
UPDATE Employees
SET Salary = 4800
WHERE EmployeeID = 2;

-- Cập nhật HireDate của nhân viên có FirstName = 'David' thành 2021-08-01
UPDATE Employees
SET HireDate = '2021-08-01'
WHERE FirstName = 'David';

-- 5️⃣ Kiểm tra kết quả sau khi cập nhật
SELECT * FROM Employees;
