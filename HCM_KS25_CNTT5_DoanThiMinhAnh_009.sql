drop database OfficeStaffManagementSystemDB;
CREATE DATABASE OfficeStaffManagementSystemDB;
USE OfficeStaffManagementSystemDB;

-- bảng nhân viên
CREATE TABLE Employees (
	employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(15) UNIQUE,
    hire_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- (1)
    salary DECIMAL(18, 2) 
    CONSTRAINT ck_salary CHECK (salary > 0) 
);

-- bảng Thông tin nhân viên
CREATE TABLE Employee_Details (
	detail_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    citizen_id VARCHAR(20) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    working_status VARCHAR(20) DEFAULT 'Active',
	CONSTRAINT fk_employees FOREIGN KEY (employee_id) REFERENCES Employees( employee_id) ON DELETE CASCADE
);
-- bảng phòng ban
CREATE TABLE Departments (
	department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    desctription TEXT
);
-- bảng dự án
CREATE TABLE Projects (
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(255) NOT NULL,
    department_id INT,
    budget DECIMAL(18, 2) ,
    project_status VARCHAR(20), -- Pending Doing Done
    CONSTRAINT ck_departments CHECK ( budget > 0),
	CONSTRAINT fk_departments FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE CASCADE
);
-- bảng Nhiệm vụ công việc
CREATE TABLE Work_Assignments (
	assignment_id INT PRIMARY KEY,
    employee_id INT,
    project_id INT,
    start_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deadline DATE NOT NULL,
    completed_date DATE,
    CONSTRAINT fk_employees_work_assignments FOREIGN KEY (employee_id) REFERENCES Employees( employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_projects FOREIGN KEY (project_id) REFERENCES Projects(project_id) ON DELETE CASCADE
);

ALTER TABLE Work_Assignments
MODIFY start_date DATE NOT NULL;

-- Phan 2
-- Insert dữ liệu 
-- Bảng employees
INSERT INTO Employees (full_name, email, phone_number, hire_date, salary)
VALUES
('Nguyen Van A', 'anv@gmail.com', '0901234567','2022-01-15 00:00:00' , 12000000),
('Tran Thi B', 'btt@gmail.com', '0912345678','2021-05-20 00:00:00' , 18000000),
('Le Van C', 'clc@gmail.com', '0922334455','2023-02-10 00:00:00' , 9500000),
('Pham Minh D', 'dpham@gmail.com', '0933445566','2020-10-05 00:00:00' , 22000000),
('Hoang Anh E', 'ehoang@gmail.com', '0944556677','2023-01-12 00:00:00' , 15000000);

-- Bảng employee_details
INSERT INTO Employee_Details (employee_id, citizen_id, address, working_status)
VALUES 
(1, '123456789', 'Ha Noi','Active'),
(2, '234567890', 'Hai Phong','Active'),
(3, '345678901', 'Da Nang', 'Inactive'),
(4, '456789012', 'Ho Chi Minh','Active'),
(5, '567890123', 'Can Tho','Active');

-- Bảng departments
INSERT INTO Departments (department_name, desctription)
VALUES 
('IT', 'Phòng công nghệ thông tin'),
('HR', 'Phòng nhân sự'),
('Marketing', 'Phòng Marketing'),
('Finance', 'Phòng tài chính'),
('Sales', 'Phòng kinh doanh');

-- Bảng projects
INSERT INTO Projects (project_name, department_id, budget, project_status)
VALUES
('Website company', 1, 50000000, 'Doing'),
('Recruitment 2025', 2, 20000000, 'Pending'),
('Ads Campaign', 3, 30000000, 'Doing'),
('Accounting System', 4, 45000000, 'Done'),
('Customer Expansion', 5, 25000000, 'Pending');

-- Bảng work_assignments
INSERT INTO Work_Assignments (assignment_id, employee_id, project_id, start_date, deadline, completed_date)
VALUES
(101, 1, 1, '2024-01-10', '2024-02-10', NULL),
(102, 2, 2, '2024-02-01', '2024-03-01', '2024-02-25'),
(103, 3, 3, '2024-03-05', '2024-04-05', NULL),
(104, 4, 4, '2023-10-10', '2023-12-10', '2023-12-05'),
(105, 5, 5, '2024-04-01', '2024-05-01', NULL);

-- TANG 5000000 CHO IT
UPDATE Projects
SET budget = budget + 5000000
WHERE department_id = 1; -- (2)

-- xoa bang ghi trong work_assignments da hoan thanh
DELETE FROM Work_Assignments
WHERE completed_date IS NOT NULL AND Assignment_id > 0;

-- Phan 3
-- Liet ke thong tin phong ban IT co budget > 30000000
SELECT p.project_id, p.project_name, p.budget 
FROM Projects p
JOIN Departments d
ON p.Department_id = d.Department_id
WHERE d.Department_name = 'IT' AND p.budget > 30000000;

-- liet ke  ds nhan vien co ngay vao lm trong 2022 va co ten mien @gmail.com
SELECT employee_id, full_name, email
FROM Employees
WHERE email LIKE '%@gmail.com' AND year(hire_date) = 2022;

-- liet ke ds nhan vien theo sap xep luong desc lay 3 nguoi bo qua nguoi cao nhat
SELECT employee_id, full_name, salary
FROM Employees
ORDER BY salary DESC
LIMIT 3 OFFSET 1;

-- Phan 4
-- Liet ke thong tin  cac cong viec chua hoan thanh (completed_date IS NULL)
SELECT w.assignment_id, e.full_name, p.project_name, w.start_date, w.deadline
FROM Employees e
JOIN Work_Assignments w ON e.employee_id = w.employee_id
JOIN Projects p ON w.project_id = p.project_id
WHERE w.completed_date IS NULL;

-- Liet ke tong ngan sach du an theo phong ban cos tong > 40000000
SELECT d.Department_name, sum(p.budget) AS Total_budget
FROM Departments d
LEFT JOIN Projects p ON d.Department_id = p.Department_id
GROUP BY d.Department_name
HAVING Total_budget > 40000000;


-- Phan 6 












